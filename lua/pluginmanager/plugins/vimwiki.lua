--[[
DOCS

vim.g.vimwiki_list = { }

    Declares a list of Wikis and where in the filesystem,
    with the syntax and extension of your choice.

vim.g.vimwiki_global_ext

    Controls whether Vimwiki hijacks all markdown files.
    0 → Vimwiki activates only for files inside vimwiki_list paths
    1 → Vimwiki treats every *.md file anywhere as a wiki file

    Effect:
    Keeps Vimwiki scoped to your wiki directory
    Prevents Vimwiki mappings from affecting normal markdown editing

vim.g.vimwiki_markdown_link_ext

    Controls how links are created, with or without .md extension
    0 → Links are created WITHOUT .md extension [Page](Page)
    1 → Links are created WITH .md extension [Page](Page.md)
    It's probably better to use 1.

]]
return {
    "vimwiki/vimwiki",
    init = function()
        vim.g.vimwiki_list = {
            {
                path = "~/.personalsync/wiki",
                syntax = "markdown",
                ext = ".md",
            },
        }
        vim.g.vimwiki_global_ext = 1
        vim.g.vimwiki_markdown_link_ext = 1
        vim.g.vimwiki_key_mappings = { headers = 0 }
    end,
}
