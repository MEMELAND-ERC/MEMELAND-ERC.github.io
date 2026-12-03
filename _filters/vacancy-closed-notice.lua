-- vacancy-closed-notice.lua
--
-- Hiring posts in Activities/news/ carry `vacancy_status: open` or `closed`.
-- A closed post disappears from the news lists and is archived under
-- "Closed Positions" on the Work with us page, but its own page stays online
-- so that shared links keep working. This filter puts a notice box at the top
-- of such a page, so a visitor arriving from an old link sees that the
-- position has been filled.
--
-- Enabled for every news post in Activities/news/_metadata.yml. Posts without
-- `vacancy_status: closed` are left unchanged.

function Pandoc(doc)
  local status = doc.meta.vacancy_status
  if status == nil or pandoc.utils.stringify(status) ~= 'closed' then
    return doc
  end

  local notice = quarto.Callout({
    type = 'important',
    title = 'This position has been filled',
    content = {
      pandoc.Para({
        pandoc.Str('Applications are closed. Current vacancies are listed on the'),
        pandoc.Space(),
        pandoc.Link('Work with us', '/JoinUs/join_us.qmd'),
        pandoc.Space(),
        pandoc.Str('page.'),
      }),
    },
  })

  table.insert(doc.blocks, 1, notice)
  return doc
end
