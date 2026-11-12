/**
 * SIDEBAR SCRIPTS
 * Updates the sidebar on scroll to highlight the current section.
 * See also:
 *  - _includes/ui/sidebar.html for the sidebar structure
 *  - _layouts/page.html for the page content structure
 */

// Collect sidebar items and current page sections. Must match the sidebar and page content structures.
const root = document.documentElement;
const sidebarItems = Array.from(document.querySelectorAll("aside div.sidebar-content li"));
const pageSections = Array.from(document.querySelectorAll("div.page-content section")).reverse();

const update = () => {
  // Sections are reversed, so un-reverse the index.
  let current = pageSections.length - 1 - pageSections
    .findIndex(section => {
      let top = section.getBoundingClientRect().top
      let bottom = section.getBoundingClientRect().bottom
      // Section is fully on-screen: show it!
      if (top >= 0 && bottom <= window.innerHeight) return true;
      // Section is on 2/3 of the screen: show it!
      return top < window.innerHeight / 3;
    });

  sidebarItems.forEach((item, index) => item.classList.toggle("current", index === current));
};

document.addEventListener("scroll", update, { passive: true });
update();
