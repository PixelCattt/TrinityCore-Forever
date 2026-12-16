-- Skyborne cloth donations in Dalaran (Belanaa Windveil 276170): the hand-in page of "A Donation of Mageweave" (99193) and
-- "A Donation of Runecloth" (99194) showed web page code under the text (Discord 12-14, Mansen: "WH.ge('icon-list-icon1')...").
-- 2026_12_01_70 took the quest text from a web page and kept everything after it: the item list, a script line, the page's map
-- data. The text stays word for word as it was; only what came after it is cut. Safe to run again.
UPDATE `quest_request_items` SET `CompletionText`='Our mages have been captivated studying the properties of this ''Mageweave'' cloth that is so common here on Azeroth. If you could produce a donation of sixty pieces of mageweave cloth it would be a most welcome boon to our studies. Such generosity would surely be noted by the High Order, as well!

If you have the sixty pieces of mageweave cloth on you and are ready to donate them, I''m able to take them from you now.' WHERE `ID`=99193;
UPDATE `quest_request_items` SET `CompletionText`='$n, thank you for your previous contributions to the High Order. As we work hard to keep up with our people''s demand for cloth, runecloth is in particularly short supply. We sincerely hope that you will be able to help us as you have in the past!

If you are willing, please bring me what runecloth you can spare. We''ll initially accept a single donation of sixty, and then we''ll go from there.' WHERE `ID`=99194;
