# Reopens the mailbox that launched a received-mail action; defaults to Inbox.
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"outbox"} run return run function pandamium:triggers/mail/dialog/build_list {type:"outbox",self:1}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"server_outbox"} run return run function pandamium:triggers/mail/dialog/build_list {type:"server_outbox",self:1}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"drafts"} run return run function pandamium:triggers/mail/dialog/build_list {type:"drafts",self:1}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"news_feed_inbox"} run return run function pandamium:triggers/mail/dialog/build_list {type:"news_feed_inbox",self:1}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"staff_inbox"} run return run function pandamium:triggers/mail/dialog/build_list {type:"staff_inbox",self:1}
return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}
