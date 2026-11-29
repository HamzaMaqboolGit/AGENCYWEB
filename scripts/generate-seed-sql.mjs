import { writeFileSync, mkdirSync, readFileSync } from "node:fs";

const now = "2026-11-29 00:00:00";
const q = (value) => `'${String(value).replaceAll("\\", "\\\\").replaceAll("'", "''")}'`;
const j = (value) => q(JSON.stringify(value));
const id = (prefix, key) => `${prefix}_${key.replace(/[^a-z0-9]+/gi, "_")}`.slice(0, 28);
const rows = [];
function content(table, slug, title, description, data, sortOrder = 0) {
  rows.push(`INSERT INTO \`${table}\` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES (${q(id(table, slug))},${q(title)},${q(slug)},${q(description || "")},'published',${sortOrder},${j(data)},${q(now)},${q(now)},NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;`);
}
const projects = [
  ["forma","Forma","Brand & digital","A quieter, more considered digital home for a modern architecture concept."],
  ["arc","Arc Objects","E-commerce","An editorial shopping experience that puts beautiful everyday objects first."],
  ["meridian","Meridian","Strategy & web design","A new perspective on travel, expressed through an immersive digital journal."],
  ["volume","Volume","Product design","An intuitive listening experience built around discovery and independent sound."],
  ["northline","Northline","Visual identity","A confident visual language for an independent outdoor concept."],
  ["still","Still","Web development","A thoughtful online experience for a slower, more intentional way of living."]
];
const services = [
  ["brand-design","Brand design","A distinctive foundation for everything you do. Identity systems, art direction and guidelines that keep your brand unmistakably yours."],
  ["product-design","Product design","Thoughtful interfaces that make complex things feel simple. From the first user journey to the smallest interaction."],
  ["ux-design-strategy","UX design & strategy","Research, structure and a clear point of view. We connect what your audience needs with what your business wants to achieve."],
  ["development","Development","Fast, accessible websites built with care. Responsive experiences with clean foundations that are ready to grow."]
];
const faqs = [
  ["faq-1","What services do you offer?","Brand identity, digital strategy, UX and product design, and custom website development. We can shape a complete engagement or help with a specific part of your project."],
  ["faq-2","How long does a project take?","The schedule depends on scope, content and feedback. After an initial conversation, you receive a proposed timeline with clear milestones before work begins."],
  ["faq-3","Do you create custom designs or use templates?","We design around your audience and your goals. Any third-party components or licensed resources are discussed and documented as part of the project."],
  ["faq-4","What do you need to get started?","Tell us about your business, your audience, your goals and your preferred timing. Existing brand assets and examples you like are useful, but a finished brief is not required."]
];
for (const [i,[slug,title,description]] of [
  ["home","We Transform Ideas Into Stunning Websites","Elevate your online presence with thoughtful design, seamless experiences and carefully crafted development."],
  ["services","Services designed around your next chapter.","Strategy, identity, design and development."],
  ["portfolio","High-quality work. Thoughtfully delivered.","Explore original design concepts, made with intention."],
  ["about","Designing online encounters that motivate.","Independent thinking. Considered design."],
  ["team","Different perspectives. One direction.","Brand thinkers, digital designers and developers."],
  ["careers","Make room for your next chapter.","Expressions of interest for future collaboration."],
  ["blog","Read our articles & publications.","Notes on design, strategy and digital craft."],
  ["pricing","The right scope. A clear proposal.","Tailored engagements, agreed upfront."],
  ["contact","Let’s make something matter.","Tell us about your next idea."],
  ["privacy","Your privacy matters.","How this website handles your information."],
  ["terms","A few ground rules.","Information about using this website."]].entries()) content("pages",slug,title,description,{body:""},i);
for (const [i,[slug,title,description]] of projects.entries()) content("portfolio_projects",slug,title,description,{category:projects[i][2],year:2026,image:`/art/project-${i}.svg`,body:`<p>${description}</p>`,gallery:[],featured:i<2},i);
for (const [i,[slug,title,description]] of services.entries()) content("services",slug,title,description,{body:`<p>${description}</p>`,image:`/art/project-${i}.svg`},i);
const articles = [
  ["a-portfolio-with-purpose","A portfolio with purpose: let your work do the talking","Design thinking","A practical approach to choosing your work, telling its story, and making every detail count."],
  ["designing-a-better-landing-page","Designing a landing page that earns attention","Web design","Clarity, hierarchy and a meaningful next step."],
  ["the-details-that-matter","The small details that make a digital experience","Development","Why performance and accessibility belong in the design process."],
  ["building-a-lasting-brand","Building a brand with room to grow","Brand strategy","Create a system, not just a collection of assets."]
];
for (const [i,[slug,title,category,description]] of articles.entries()) content("blog_posts",slug,title,description,{category,body:`<p>${description}</p>`,image:`/art/project-${i}.svg`,featured:i===0,publishedAt:now},i);
for (const [i,[slug,title,answer]] of faqs.entries()) content("faqs",slug,title,"",{answer,category:"General"},i);
const sections = [
  ["hero","We Transform Ideas Into Stunning Websites","Elevate your online presence with thoughtful design, seamless user experiences, and carefully crafted development.",{kind:"hero",ctaLabel:"Book a call",ctaUrl:"/contact"}],
  ["gallery","Selected design explorations","",{kind:"gallery",items:[0,1,2,3,2,3,4,5].map((projectIndex,i)=>({title:projects[projectIndex][1],image:`/art/device-${i}.svg`,url:`/portfolio/${projects[projectIndex][0]}`}))}],
  ["about","Designing Online Encounters That Motivate","A considered eye and a curious mind. We connect your ambition with thoughtful design to create digital experiences with a clear sense of purpose.",{kind:"about",body:"From the first conversation to the final detail, collaboration is at the heart of our process.",image:"/team.jpg",ctaLabel:"More info",ctaUrl:"/about"}],
  ["portfolio","High-quality work delivered thoughtfully.","Explore original, self-initiated design concepts, made with intention.",{kind:"portfolio"}],
  ["services","Services designed to empower your digital presence.","A connected approach to strategy, identity, design and development.",{kind:"services"}],
  ["testimonials","Good work starts with good relationships.","Verified client feedback will appear here with permission.",{kind:"testimonials"}],
  ["blog","Read our articles & publications.","Ideas and observations at the meeting point of strategy, design and digital craft.",{kind:"blog"}],
  ["faq","Frequently asked questions.","Still curious? Start a conversation.",{kind:"faq"}],
  ["cta","Ready to elevate your digital presence?","A bold idea. A fresh perspective. A digital experience that feels entirely yours.",{kind:"cta",ctaLabel:"Book a call",ctaUrl:"/contact"}]
];
for (const [i,[slug,title,description,data]] of sections.entries()) content("page_sections",slug,title,description,data,i);
content("site_settings","general","OneDot Technologies settings","",{agencyName:"OneDot Technologies",email:"",phone:"",bookingUrl:"/contact",ctaLabel:"Book a call",socialLinks:[]});
content("site_settings","footer","Footer","",{copyright:"OneDot Technologies. All rights reserved.",tagline:"Independent minds. Considered digital craft.",socialLinks:[]});
content("site_settings","seo","Default SEO","",{seoTitle:"OneDot Technologies — Design & development",seoDescription:"Thoughtful design, distinctive brands and digital experiences."});
for (const [i,title] of ["Services","Portfolio","About","Blog","Pricing","Contact"].entries()) content("navigation_items",title.toLowerCase(),title,"",{url:`/${title.toLowerCase()}`,placement:"header"},i);
for (const name of ["Super Admin","Admin","Editor","Viewer"]) rows.push(`INSERT IGNORE INTO roles (id,name) VALUES (${q(id("role",name))},${q(name)});`);
mkdirSync("database", { recursive: true });
writeFileSync("database/seed.sql", `-- Idempotent OneDot Technologies content seed. No passwords or credentials are included.\nSET NAMES utf8mb4;\nSTART TRANSACTION;\n${rows.join("\n")}\nCOMMIT;\n`);
writeFileSync("database/install.sql", readFileSync("database.sql"));
writeFileSync("database/full-install.sql", readFileSync("database.sql") + "\n" + readFileSync("database/seed.sql"));
console.log(`Generated ${rows.length} idempotent content statements.`);
