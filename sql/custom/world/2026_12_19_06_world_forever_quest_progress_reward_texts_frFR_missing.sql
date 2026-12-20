-- WoW Forever: French (frFR) quest progress texts (quest_request_items_locale.CompletionText, what the quest giver says
-- while you still have the quest) and reward texts (quest_offer_reward_locale.RewardText, what they say when you turn it in)
-- that a French client still showed in English.
-- Progress: 28 official French texts (same English text in the 3.3.5 French data) and 1296 new translations.
-- Reward: 4 official and 1316 new. Only fills a text that is missing, empty or still English. Safe to run again.
SET NAMES utf8mb4;

DROP TEMPORARY TABLE IF EXISTS `tmp_fr_ri`;
CREATE TEMPORARY TABLE `tmp_fr_ri` (`ID` INT UNSIGNED NOT NULL PRIMARY KEY, `fr` MEDIUMTEXT NOT NULL) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `tmp_fr_ri` (`ID`,`fr`) VALUES
(16,'Les travaux des champs, ça donne soif, et je cherche toujours de l''eau de source bien fraîche.$B$BSi vous en avez, je suis prêt à faire un échange.'),
(57,'Revenez me voir quand vous aurez tué 15 démons squelettes et 15 horreurs squelettes, $n.'),
(97,'Oui, $n ?'),
(111,'J''ai hâte de voir la tête de mes amis !$B$BIls ne vont jamais s''y attendre'),
(128,'Revenez une fois que vous aurez tué 15 Champions Rochenoire.'),
(155,'Qu''est-ce que vous me voulez ? Je suis un homme très occupé...'),
(201,'Alors ? Vous avez réussi à localiser le camp ?'),
(308,'Pfff ! Il y a toute cette gnôle ici, mais j''ai l''ordre formel de ne pas y toucher. Si seulement je pouvais goûter un peu de notre bière du Tonnerre... ça m''aiguiserait l''esprit, sans mentir !'),
(410,'C''est une vieille table, cabossée et tachée de sang.'),
(434,'Oui, $n ? Les choses avancent avec Tyrion ? Il m''a mis au courant de la situation et je l''ai aidé à faire croire à Marzon qu''il devait se rendre au château.$B$BMarzon est une épine dans le pied de bien des gens à Hurlevent, dont plusieurs sont des amis proches. Personne ne s''en prend à mes amis... pas si on tient à sa santé.$B$BDommage que je rende indirectement service à Shaw et au SI:7 au passage. Enfin, aucun plan n''est parfait.'),
(455,'Vous venez du Loch Modan ? Comment est la situation avec les orcs à la porte d''Algaz ?'),
(504,'Il vous reste des va-t-en-guerre à tuer, $n. Vous devriez être là-haut dans les montagnes à accomplir votre tâche, pas ici en bas avec votre arme rangée.'),
(505,'Vous avez tué ces brutes du Syndicat, j''espère ?'),
(516,'Avez vous localisé leur base, $N ? Le tempspasse et c''est essentiel !'),
(564,'Les lions des montagnes déciment nos chevaux à tour de bras et vous, vous venez faire la causette sur la météo et je ne sais quoi.$b$bFaudrait que je me trouve un vrai héros. Plus de tueries et moins de bavardages.'),
(578,'Les trolls possédaient des objets magiques vraiment extraordinaires, $n. Et voilà que j''ai peut-être l''occasion d''en ajouter un à ma vaste collection. Avez-vous réussi à trouver l''origine de la rumeur ?'),
(579,'Le roi Anduin accorde une grande importance au savoir, et il a donc financé la copie de divers ouvrages et écrits mis à la disposition du public. C''est très simple : vous m''apportez un bon de bibliothèque, et je peux vous donner un exemplaire de l''un des livres disponibles.'),
(593,'Yenniku se tient devant vous, hébété, l''esprit ailleurs...'),
(614,'Ohé, $n ! Vous avez trouvé Gorlash ? Ce coffre était mon préféré, et il a un compartiment secret qui renfermait mes plus grands trésors !'),
(618,'Vous avez mon coutelas, $n ?'),
(619,'C''est un bateau abandonné. Ces mont sont imprimés sur son flan avec de la peinture rayée et passée :$B$B"La Revenche de Smott"'),
(620,'Bonjour. Vous avez affaire à moi ?'),
(679,'J''ai vu votre courage finalement décroître. Il semblerait que mon instinct était correct à votre sujet, votre force n''est rien comparé à votre bravoure.$B$BRevenez quand les têtes de ces bêtes auront été tranchées, ou ne revenez jamais.'),
(731,'Le prospecteur est-il vivant ?'),
(739,'Avez-vous des nouvelles du sort d''Agmond ? L''avez-vous trouvé ?'),
(745,'Si les Crins Pâles avaient respecté la terre et ses habitants un peu plus, ce conflit n''aurait jamais eu lieu.'),
(779,'Le Sceau de la Terre repose ici, avec trois alcôves creusées pour la pierre runique d''améthyste, la pierre runique d''opale et la pierre runique de diamant.'),
(795,'Le Sceau de la Terre repose ici, avec trois alcôves creusées pour la pierre runique d''améthyste, la pierre runique d''opale et la pierre runique de diamant.'),
(863,'Je peux vous aider ?'),
(909,'Ah, rebonjour, $n. J''étais en train de lire les vagues de la mer, comme je le fais toujours. Qu''est-ce qui vous amène à l''avant-poste ?'),
(934,'Avec les druides, l''Arbre-Oracle et l''archidruide surveillent de près la croissance de Teldrassil. Mais si nous avons un nouveau foyer, nos vies immortelles ne nous ont pas été rendues.'),
(985,'Ne retenez pas votre main devant ce qui doit être fait, mon enfant. Je sais combien l''idée de tuer les créatures de la forêt doit vous répugner, mais dans ce cas, c''est nécessaire. Aucun remède n''a été trouvé contre la corruption qui s''est répandue dans la forêt, et nous devons faire ce que nous pouvons pour en freiner la progression jusqu''à ce qu''on en découvre un.'),
(995,'Oui, $n ?'),
(996,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(998,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(1053,'La corruption du monastère ne prendra pas fin tant que ses plus hauts dignitaires n''auront pas été éliminés.$b$bAu nom de la Lumière, tuez la grande inquisitrice Blanchetête, le commandant écarlate Mograine, Hérode, le champion écarlate, et le maître-chien Loksey. Une fois qu''ils seront tombés, peut-être la vraie cause pourra-t-elle renaître. D''ici là, quiconque croise le chemin de la Croisade est en danger.$b$bPartez d''Austrivage et faites ce qui doit être fait !'),
(1127,'Vous avez ces mixtures de Zanzil, $n ?'),
(1168,'Mok''Morokk dire à tous les ogres rester ici et garder endroit. Moi penser ogres doivent tuer armée de dragons noirs et reprendre vieille maison.$b$bToi aider ogres reprendre maison. Aider ogres se venger.'),
(1173,'Je croyais que vous alliez essayer de chasser Mok''Morokk du village. Au lieu de ça, vous venez me faire la conversation ?'),
(1192,'J''aimerais intégrer de l''indurium à différentes pièces de nos bolides, mais il me faut de grandes quantités d''indurium brut pour les fabriquer.$b$bVous trouverez du minerai d''indurium dans le site de fouilles d''Uldaman, dans les Terres ingrates, de l''autre côté de la mer, en Khaz Modan.$b$bLes gnomes s''approvisionnent de leur côté, il est donc important d''avoir notre propre réserve pour ne pas nous laisser distancer.'),
(1193,'Un grand piège cassé se trouve devant vous. Apparemment, les ogres ont tenté de le réparer, sans succès. Une note griffonnée à la hâte est posée à côté, et curieusement, elle détaille exactement ce qu''il faut pour le réparer : un gadget en thorium et de l''huile de givre. Une fois réparé, le piège pourrait attraper un ogre qui passerait à proximité, et l''on pourrait ainsi l''éviter.$b$bÀ l''évidence, c''est une chance que si peu d''ogres sachent lire.$b$bÀ l''évidence.'),
(1222,'Vous avez vu M. Ignatz ? Je l''ai envoyé dans le marais il y a un moment et il n''est pas revenu !'),
(1273,'Vous avez trouvé Reethe ?'),
(1514,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(1657,'Avez-vous livré notre « cadeau » aux habitants d''Austrivage ?$B$B<Mande-l''ombre Yanka a un rire mauvais.>'),
(1714,'Le chaudron bouillonne. Ses vapeurs vous attirent...'),
(1878,'Déjà de retour, $n ? Si vous avez cinq autres outres de Bat-le-désert, j''ai un colis à votre nom !'),
(1955,'Vous allez devoir tuer ce démon pour débarrasser l''orbe de sa souillure, $n.'),
(2240,'Vous avez quelque chose à signaler ?'),
(2358,'Vous avez les cornes du prince démon ?'),
(2523,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(2741,'Le Super-Oeuf-O-Matic est la dernière invention de Curgle Cranklehop. C''est une machine assez impressionnante.$B$BLe Super-Oeuf-O-Matic crachote furieusement quand vous approchez du panneau de commande.'),
(2742,'Rin''ji a peur !'),
(2747,'J''ai vu très peu d''œufs rapportés de Féralas en aussi parfait état. Ce sont des œufs de la plus rare espèce...'),
(2748,'Un bel œuf est un œuf qui, dans des conditions idéales, éclora sans subir les effets maléfiques des incantations des ogres Gordunni.'),
(2749,'Les œufs d''hippogriffe ordinaires éclosent environ une fois sur deux. Nous faisons de notre mieux pour en prendre soin et, avec un peu de chance, ils écloront.'),
(2750,'Ce sont les œufs qu''on ne peut pas sauver ; ils n''écloront jamais.'),
(2767,'Oui, je suis Oglethorpe Obnoticus, maître inventeur, à votre service ! Bon, puis-je vous aider en quelque chose ?'),
(2843,'C''est prêt !'),
(2878,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(2881,'Vous l''avez déjà fait, mais nous continuerons d''accepter tous les colliers tribaux trolls que vous trouverez et voudrez bien nous remettre. En me les rapportant, vous continuerez d''améliorer votre réputation auprès des Marteaux-hardis ; si vous êtes prêt à vous battre pour nous, nous serons prêts à nous battre pour vous !$B$BIl me faut cinq colliers tribaux trolls pour que ça compte, $n.'),
(2904,'Hein ? Kernobee est vivant ??'),
(2929,'La tâche est-elle accomplie ? A-t-il imploré la clémence ? La pitié ??'),
(2932,'Vous n''avez pas accompli la tâche que je vous ai confiée, $n.'),
(2936,'Connaissez-vous le nom du dieu araignée ?'),
(2953,'Le Brille-o-Matic 5200 est vide ; il attend un objet couvert de crasse à nettoyer et trois pièces d''argent pour démarrer !'),
(2995,'L''essentiel, c''est de garder les elfes du Haut-val isolés. Avez-vous trouvé le gîte ?'),
(3063,'Les ailes des harpies Ruissenord sont noires comme la nuit ; ne les quittez pas des yeux, de peur qu''elles ne disparaissent dans les ténèbres.'),
(3362,'J''aimerais examiner de plus près ce cactus dans la vallée... Alors laissez-en un morceau intact, d''accord ?'),
(3514,'Nous ne pouvons pas laisser l''Alliance sur nos terres, $n. Faites-le savoir.'),
(3644,'Pour renouveler votre carte de membre, vous devez payer les frais de renouvellement de deux pièces d''or.'),
(3645,'Pour renouveler votre carte de membre, vous devez payer les frais de renouvellement de deux pièces d''or.'),
(3646,'Pour renouveler votre carte de membre, vous devez payer les frais de renouvellement de deux pièces d''or.'),
(3647,'Pour renouveler votre carte de membre, vous devez payer les frais de renouvellement de deux pièces d''or.'),
(3792,'Rebonjour, $n. Mes recherches avancent plutôt bien, mais si vous avez cinq autres fibres d''aurore, je serai heureux de vous en débarrasser. Enfin... heureux est une façon de parler ; plus je reste près d''elles, plus je me sens mal à l''aise. Mais mes recherches exigent que je m''accroche et que j''aille jusqu''au bout.'),
(3803,'L''archidruide cherche toujours de la fibre d''aurore supplémentaire pour les recherches du Cercle cénarien. Nous la prenons par lots de dix, et nous vous récompensons avec une cache de marchandises qui devraient vous être utiles. Quand vous en aurez dix, prévenez-moi et je vous récompenserai en conséquence.'),
(3804,'L''archidruide cherche toujours plus de fibre d''aurore pour le projet de recherche du Cercle cénarien sur le cratère d''Un''Goro. Nous la prenons par lots de dix, et nous vous récompensons avec une cache de marchandises qui devraient vous être utiles. Quand vous en aurez dix, prévenez-moi et je vous récompenserai en conséquence.'),
(4003,'<La princesse Moira se recroqueville de peur.>'),
(4041,'Apportez-moi une évoracine et, bien sûr, je pourrai vous préparer cet élixir de Videre.$B$BJe sais toutes sortes de choses sur les plantes et l''alchimie... Tenez, laissez-moi vous raconter la fois où j''ai transmuté de l''or à partir du fromage que j''allais manger au déjeuner... hé... Où allez-vous ?'),
(4081,'Qu''y a-t-il, $r ? Vous ne voyez pas que j''ai un peloton à commander ?$B$B'),
(4082,'Encore vous ? Je dois reconnaître que vous êtes $gtenace:tenace;, $n.'),
(4083,'Le calice spectral flotte dans les airs, montant et descendant lentement... comme au rythme d''un cœur mourant.'),
(4103,'Posséder une balise cénarienne permet de voir un éclat d''âme corrompu sur les bêtes souillées qu''on abat pour le bien commun. Je broie ces éclats pour en faire un composant utilisable dans la fabrication du baume végétal cénarien. Nous utiliserons ce baume pour rendre la santé aux plantes corrompues.$B$BEn échange de ces éclats, je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(4104,'Si vous avez une balise cénarienne sur vous quand vous minez à Gangrebois, vous pourrez voir le vitriol souillé qui corrompt les filons de métal brut. Je sais purifier ce vitriol et le transformer en un composant qui entre dans la fabrication du baume végétal cénarien. Vous utiliserez ensuite ce baume sur les plantes sauvages qui ont besoin d''être sauvées.$b$bSi vous avez récolté du vitriol souillé, je vous donnerai du baume végétal cénarien que j''ai déjà préparé.'),
(4105,'Une balise cénarienne permet à un herboriste aguerri de repérer l''insidieuse gangrelierre, un produit malfaisant de la corruption de Gangrebois. Mon travail ici m''a appris à purifier la gangrelierre pour en faire un composant purifiant... utilisé dans ce que nous appelons désormais le baume végétal cénarien.$b$bQuand vous cueillez des plantes à Gangrebois, vous devriez trouver de la gangrelierre tant que vous avez la balise. En échange de ce que vous m''apporterez, je vous donnerai du baume végétal cénarien tout prêt.'),
(4106,'Une balise cénarienne permet à un dépeceur bien formé de repérer des lambeaux de peau souillée sur le gibier de Gangrebois. Je transforme ces lambeaux apparemment inutiles en une pâte épaisse qui sert d''accélérateur pour le baume végétal cénarien. Quand vous dépecez vos proies ici à Gangrebois, assurez-vous d''avoir une balise sur vous !$B$BQuand vous aurez récupéré des lambeaux souillés, apportez-les-moi et je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(4107,'La puissance d''un objet magique désenchanté se mesure à l''essence qu''il produit. J''ai trouvé un moyen de transformer l''essence brute utilisée par les enchanteurs en un composant adapté à la fabrication du baume végétal cénarien. Pas besoin de balise cénarienne pour cela : tout objet désenchanté qui donne des essences du Néant inférieures fera l''affaire.$b$bIl me suffit d''une seule essence du Néant inférieure ; en échange, je vous donnerai des baumes végétaux cénariens. Cette essence est extrêmement puissante : un tout petit peu suffit amplement !'),
(4108,'Posséder une balise cénarienne permet de voir un éclat d''âme corrompu sur les bêtes souillées qu''on abat pour le bien commun. Je broie ces éclats pour en faire un composant utilisable dans la fabrication du baume végétal cénarien. Nous utiliserons ce baume pour rendre la santé aux plantes corrompues.$B$BEn échange de ces éclats, je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(4109,'Si vous avez une balise cénarienne sur vous quand vous minez à Gangrebois, vous pourrez voir le vitriol souillé qui corrompt les filons de métal brut. Je sais purifier ce vitriol et le transformer en un composant qui entre dans la fabrication du baume végétal cénarien. Vous utiliserez ensuite ce baume sur les plantes sauvages qui ont besoin d''être sauvées.$b$bSi vous avez récolté du vitriol souillé, je vous donnerai du baume végétal cénarien que j''ai déjà préparé.'),
(4110,'Une balise cénarienne permet à un herboriste aguerri de repérer l''insidieuse gangrelierre, un produit malfaisant de la corruption de Gangrebois. Mon travail ici m''a appris à purifier la gangrelierre pour en faire un composant purifiant... utilisé dans ce que nous appelons désormais le baume végétal cénarien.$b$bQuand vous cueillez des plantes à Gangrebois, vous devriez trouver de la gangrelierre tant que vous avez la balise. En échange de ce que vous m''apporterez, je vous donnerai du baume végétal cénarien tout prêt.'),
(4111,'Une balise cénarienne permet à un dépeceur bien formé de repérer des lambeaux de peau souillée sur le gibier de Gangrebois. Je transforme ces lambeaux apparemment inutiles en une pâte épaisse qui sert d''accélérateur pour le baume végétal cénarien. Quand vous dépecez vos proies ici à Gangrebois, assurez-vous d''avoir une balise sur vous !$b$bQuand vous aurez récupéré des lambeaux souillés, apportez-les-moi et je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(4112,'La puissance d''un objet magique désenchanté se mesure à l''essence qu''il produit. J''ai trouvé un moyen de transformer l''essence brute utilisée par les enchanteurs en un composant adapté à la fabrication du baume végétal cénarien. Pas besoin de balise cénarienne pour cela : tout objet désenchanté qui donne des essences du Néant inférieures fera l''affaire.$b$bIl me suffit d''une seule essence du Néant inférieure ; en échange, je vous donnerai des baumes végétaux cénariens. Cette essence est extrêmement puissante : un tout petit peu suffit amplement !'),
(4113,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4114,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4115,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4116,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4117,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fouetracine. Les racines visibles de la plante semblent dures et coriaces, et une pellicule visqueuse en pend. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4118,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4119,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à un dragon nocturne. Les fruits qui pendent de la plante semblent pourris et vénéneux. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4144,'Voilà le plan, $n : allez cueillir des pousses de pétale-de-sang ; vous savez, les plantes qui n''ont pas encore fini de pousser, et rapportez-les ici. Ensuite, je verrai ce que la brume atal''ai peut faire.$B$BVous me trouvez peut-être rancunier... En fait, vous avez raison ! $B$BLa vérité, c''est que je connais le chemin pour sortir d''ici, mais tant que Larion n''aura pas admis que j''ai raison, je ne bouge pas d''ici !$B$BAlors filez, trouvez ces pousses de pétale-de-sang et amusons-nous un peu !'),
(4145,'Muigin doit d''abord s''excuser, après je lui reparlerai !'),
(4148,'Pour que le zappeur fonctionne, il lui faut un échantillon de la créature ciblée. Allez dans le cratère et ramassez une pousse de pétale-de-sang. Ensuite, je pourrai le régler pour qu''il marche sur les petits amis de Muigin...$B$BS''il n''était pas aussi têtu, nous serions déjà en route pour la maison... Mais en attendant, je vais juste lui montrer que sa petite farce ne me fait ni chaud ni froid !'),
(4221,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4222,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4261,'Qu''avez-vous vu dans cette terre corrompue ?'),
(4263,'Le démon est-il mort ??'),
(4265,'Vous avez quelque chose à signaler, $n ?'),
(4295,'Oh, de la bière ! Je tuerais pour une bière Sombrefer !! Vite, je suis en train de dessoûler ! Je le sais parce que la sobriété me brouille la vue... et du coup, vous ressemblez $gau:à la; $r que j''ai tué la semaine dernière !'),
(4343,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4381,'La table du pylône vous permet de combiner des cristaux de puissance verts avec des cristaux de puissance jaunes.$B$BD''après le manuel de J.D., cette combinaison peut servir à vous soigner, vous ou vos alliés.'),
(4382,'La table du pylône vous permet de combiner des cristaux de puissance verts avec des cristaux de puissance bleus.$B$BD''après le manuel de J.D., cette combinaison peut servir à augmenter votre esprit.'),
(4383,'La table du pylône vous permet de combiner des cristaux de puissance verts avec des cristaux de puissance rouges.$B$BD''après le manuel de J.D., cette combinaison peut servir à renforcer votre protection contre les dégâts physiques.'),
(4384,'La table du pylône vous permet de combiner des cristaux de puissance rouges avec des cristaux de puissance bleus.$B$BD''après le manuel de J.D., cette combinaison peut servir à affaiblir les défenses d''un ennemi.'),
(4385,'La table du pylône vous permet de combiner des cristaux de puissance rouges avec des cristaux de puissance jaunes.$B$BD''après le manuel de J.D., cette combinaison peut servir à créer une grande explosion qui inflige des dégâts à vos ennemis.
'),
(4386,'La table du pylône vous permet de combiner des cristaux de puissance bleus avec des cristaux de puissance jaunes.$B$BD''après le manuel de J.D., cette combinaison peut servir à créer un bouclier qui inflige des dégâts aux ennemis.
'),
(4401,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4403,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4443,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fouetracine. Les racines visibles de la plante semblent dures et coriaces, et une pellicule visqueuse en pend. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4444,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fouetracine. Les racines visibles de la plante semblent dures et coriaces, et une pellicule visqueuse en pend. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4445,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fouetracine. Les racines visibles de la plante semblent dures et coriaces, et une pellicule visqueuse en pend. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4446,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fouetracine. Les racines visibles de la plante semblent dures et coriaces, et une pellicule visqueuse en pend. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4447,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à un dragon nocturne. Les fruits qui pendent de la plante semblent pourris et vénéneux. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4448,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à un dragon nocturne. Les fruits qui pendent de la plante semblent pourris et vénéneux. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4461,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fouetracine. Les racines visibles de la plante semblent dures et coriaces, et une pellicule visqueuse en pend. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4462,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à un dragon nocturne. Les fruits qui pendent de la plante semblent pourris et vénéneux. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4463,'Présentez les composants, $gmortel:mortelle;.$B$BJ''exigerai aussi un paiement de trente pièces d''or pour cette création.'),
(4464,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4465,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une chantefleur. Une odeur âcre et malsaine émane de la plante. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4466,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4467,'Vous avez trouvé une version maladive et corrompue de ce qui ressemble à une fleur-de-vent. Les baies qui pendent de la plante semblent pourries et vénéneuses. Elle a désespérément besoin de soins pour retrouver son état normal.'),
(4481,'Tout a un prix en ce monde. Le prix de l''objet précis que vous cherchez est de trente pièces d''or.$B$BNaturellement, je conserverai la majeure partie des composants que vous avez récoltés. Mais ne vous inquiétez pas, vous aurez votre bibelot.'),
(4482,'Trente pièces d''or, $R. Trente pièces d''or et les composants requis.'),
(4483,'Si c''est la résilience que vous désirez, trente pièces d''or il me faudra.'),
(4484,'Ne me faites pas perdre mon temps, $R. Donnez-moi ce que j''exige. Trente pièces d''or et les composants.'),
(4521,'Revenez me faire votre rapport quand vous aurez accompli la tâche que je vous ai confiée.'),
(4561,'Vous prenez un échantillon de limon du cratère d''Un''Goro et en versez un peu dans les divers tubes et béchers posés sur la table. Tandis que le mélange se met à bouillir et à gicler, le limon change de couleur. Quand la réaction ralentit et que les liquides se calment, vous apercevez une petite boîte de Petri contenant vos échantillons de limon d''Un''Goro purifiés, ainsi que quelques autres résidus.'),
(4603,'Le Brille-o-Matic 5200 est vide ; il attend un objet couvert de crasse à nettoyer et trois pièces d''argent pour démarrer !'),
(4604,'Le Brille-o-Matic 5200 est vide ; il attend un objet couvert de crasse à nettoyer et trois pièces d''argent pour démarrer !'),
(4621,'T''es déjà de retour, satané moussaillon ! T''as fait c''que j''t''ai ordonné ? Si tu nous fais faux bond, tu marcheras sur la planche.$B$BArrrrr...'),
(4661,'Vous prenez un échantillon de limon de Gangrebois et en versez un peu dans les divers tubes et béchers posés sur la table. Tandis que le mélange se met à bouillir et à gicler, le limon change de couleur. Quand la réaction ralentit et que les liquides se calment, vous apercevez une petite boîte de Petri contenant vos échantillons de limon de Gangrebois altérés, ainsi que quelques autres résidus.'),
(4701,'Avez-vous découvert la source de la menace des worgs et réglé le problème ?'),
(4721,'Vous connaissez vos ordres, $n.'),
(4724,'Maintenant que la maîtresse de la meute est morte, nous pouvons commencer à éclaircir les rangs des sentinelles worgs du pic et, à terme, progresser vers la ville.'),
(4771,'N''oubliez pas, $n : nous devons être tolérants, mais inflexibles dans nos convictions !'),
(4786,'Un instant, $n...'),
(4801,'Au Berceau-de-l''Hiver, tu vas combattre de grands félins appelés sabres-de-givre. Ces bêtes ont une vitesse et une ruse incroyables. Si tu veux gagner la vitesse du sabre-de-givre, apporte-moi les E''ko que tu trouves sur eux.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.'),
(4802,'Au Berceau-de-l''Hiver, tu vas combattre des créatures égarées appelées furbolgs Tombe-hiver. Par la volonté de leur chef, ils ont gagné une force incroyable. Si tu veux gagner la puissance des Tombe-hiver, apporte-moi les E''ko que tu trouves sur eux.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.'),
(4803,'Au Berceau-de-l''Hiver, tu trouveras de grands ours à la peau extrêmement épaisse. Ces ours Dents-d''éclat tirent une grande protection de leur résistance. Si tu veux gagner la résistance au feu, apporte-moi les E''ko que tu trouves sur les Dents-d''éclat.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.
'),
(4804,'Au Berceau-de-l''Hiver, tu vas combattre de grandes créatures volantes appelées Vent-glacial. Ces bêtes maîtrisent la magie du givre. Si tu veux gagner la résistance au givre, apporte-moi les E''ko que tu trouves sur les Vent-glacial.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.
'),
(4805,'Au Berceau-de-l''Hiver, tu vas combattre de grandes créatures appelées yétis Chardon-de-glace. Ces bêtes sont lentes, mais leur épaisse fourrure les protège et leur permet d''esquiver bien des coups. Si tu veux gagner la capacité d''esquiver les attaques, apporte-moi les E''ko que tu trouves sur eux.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.
'),
(4806,'Au Berceau-de-l''Hiver, tu as combattu les grands géants de glace appelés Cogne-givre. Ils disposent d''une puissance et d''une force brutes. Si tu veux gagner la force des Cogne-givre, apporte-moi les E''ko que tu trouves sur eux.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.'),
(4807,'Au Berceau-de-l''Hiver, tu vas combattre de puissantes créatures qui semblent posséder un don inné pour la magie. Ces sélénides peuvent utiliser des magies puissantes. Si tu veux augmenter ton intelligence, apporte-moi les E''ko que tu trouves sur les chouettards de là-bas.$B$BRappelle-toi, tu dois avoir la cache de Mau''ari dans ton inventaire si tu veux chasser les E''ko.
'),
(4811,'Qu''avez-vous à signaler sur ce cristal rouge ? Existe-t-il seulement ?'),
(4904,'Thalia Peau-d''ambre :'),
(4961,'Vous allez devoir tuer ce démon pour débarrasser l''orbe de sa présence à jamais, $n.'),
(5042,'Il me faudra 4 éclats de sang si tu veux la force d''Agamaggan, $r.$B$BTes ennemis trembleront devant ta force si tu reçois cette bénédiction. <renifle>$B$BLes plus grands guerriers des Crins-de-Rasoir sont imprégnés d''une telle puissance !'),
(5043,'On dit que les meilleurs éclaireurs de ma tribu sont d''une précision inégalée, et qu''aucun voleur <renifle> ne pourrait rivaliser avec leur vivacité au combat.$B$BApporte-moi 4 éclats de sang et je te rendrai plus agile que n''importe quel huran de naissance.'),
(5044,'Les chamans et les géomanciens des tribus huranes <renifle> invoquent la force d''Agamaggan pour les aider au combat et dans leurs rituels, $r.$B$BSi toi aussi tu veux la puissance supplémentaire de la bénédiction d''Agamaggan pour tes sorts, apporte-moi 4 éclats de sang et Mangletooth t''aidera. <renifle>'),
(5045,'Les guerriers de toutes sortes <renifle> ont besoin d''un esprit fort. Il te pousse à de plus grands exploits quand tout espoir est perdu. Les <renifle> Crins-de-Rasoir le savent bien. Nous sommes une tribu spirituelle : nous sommes plus fiers de notre lien avec Agamaggan que de notre talent <renifle> au combat.$B$BApporte-moi 4 éclats de sang et je bénirai ton esprit pour la bataille. <renifle>'),
(5046,'Tous ceux qui <renifle> partent au combat ont besoin de protection. Leurs os doivent être solides. Leur peau dure. <renifle> Ma tribu le sait bien elle aussi, et pour ajouter à la protection naturelle de nos piquants et de notre cuir, <renifle> nous invoquons souvent Agamaggan pour qu''il nous protège avant d''aller à la guerre.$B$BApporte-moi 4 éclats de sang <renifle> et je t''accorderai la même protection.'),
(5059,'Le bois de la porte des latrines commence à se fendre sur les bords du chambranle, comme si quelqu''un avait tenté encore et encore de la forcer. Elle est pour l''instant solidement verrouillée de l''extérieur.$B$BQuand vous secouez la porte, vous entendez un gémissement guttural venant de l''intérieur ! Quoi qu''il y ait là-dedans, ça n''a vraiment pas l''air amical.'),
(5060,'Une armoire extrêmement robuste se dresse devant vous, solidement fermée par une serrure intégrée. La façade de l''armoire est profondément rayée et marquée, sans doute par de nombreuses tentatives violentes et infructueuses de percer les secrets qu''elle dissimule.$B$BSi vous voulez ouvrir cette armoire, il vous faudra trouver la clé.'),
(5067,'À moins que vous ayez tout ce qu''il me faut, vous me faites perdre mon temps.'),
(5122,'La puissance de cette chapelle me donne la force de résister à la corruption de mon cœur. Si je la quitte, je deviendrai un chevalier de la mort. Mais il existe un médaillon, le médaillon de foi, qui me donnera la force dont j''ai besoin pour partir.$B$BJe vous en prie, $n, récupérez ce médaillon. Il est gardé par Malor le Zélé, un membre fanatique de la Confrérie écarlate qui réside au fond du bastion Écarlate, dans l''ouest de Stratholme.'),
(5150,'Dadanga lève les yeux vers vous quand vous approchez. Elle semble espérer quelque chose...$B$BElle a sans doute faim !$B$BIl doit bien pousser dans le cratère quelque chose qui ferait l''en-cas idéal pour un grand herbivore. Dadanga est une grande fille : quoi que vous lui apportiez, il en faudra beaucoup !'),
(5203,'Vous semblez à bout de souffle, $n. Ça va, ou il y a un problème ?'),
(5218,'Le chaudron de peste du Fléau se dresse devant vous, crachant d''énormes quantités de toxines dans l''air. Un petit panneau d''accès quelconque se trouve à la base de la vaste plate-forme du chaudron.$B$BComme vous avez déjà vaincu le seigneur du chaudron et récupéré sa clé, vous êtes libre d''ajouter les composants adéquats dans le chaudron pour fabriquer un antidote à la peste.'),
(5221,'Le chaudron de peste du Fléau se dresse devant vous, crachant d''énormes quantités de toxines dans l''air. Un petit panneau d''accès quelconque se trouve à la base de la vaste plate-forme du chaudron.$B$BComme vous avez déjà vaincu le seigneur du chaudron et récupéré sa clé, vous êtes libre d''ajouter les composants adéquats dans le chaudron pour fabriquer un antidote à la peste.'),
(5224,'Le chaudron de peste du Fléau se dresse devant vous, crachant d''énormes quantités de toxines dans l''air. Un petit panneau d''accès quelconque se trouve à la base de la vaste plate-forme du chaudron.$B$BComme vous avez déjà vaincu le seigneur du chaudron et récupéré sa clé, vous êtes libre d''ajouter les composants adéquats dans le chaudron pour fabriquer un antidote à la peste.'),
(5227,'Le chaudron de peste du Fléau se dresse devant vous, crachant d''énormes quantités de toxines dans l''air. Un petit panneau d''accès quelconque se trouve à la base de la vaste plate-forme du chaudron.$B$BComme vous avez déjà vaincu le seigneur du chaudron et récupéré sa clé, vous êtes libre d''ajouter les composants adéquats dans le chaudron pour fabriquer un antidote à la peste.'),
(5402,'La pierre du Fléau de serviteur est l''insigne de la piétaille du Fléau. On la trouve parfois sur les plus faibles de leurs troupes postées dans les Maleterres, même si le mot « faibles » doit évidemment être pris avec des pincettes. Où qu''il soit, le Fléau ne doit jamais être sous-estimé.$B$BL''Aube d''argent offre actuellement un jeton de bravoure en échange de vingt de ces insignes ; un échange que je ferai avec plaisir, à condition que vous ayez gagné assez de pierres du Fléau !'),
(5403,'La pierre du Fléau d''envahisseur est l''insigne des troupes d''élite du Fléau. On la trouve parfois sur les plus forts de leurs soldats postés dans les Maleterres. Tuer une telle créature est un véritable défi, mais un défi qu''il faut savourer quand on a pour mission de vaincre le mal.$B$BL''Aube d''argent offre actuellement un jeton de bravoure en échange de dix de ces insignes. Apportez-les-moi ici et je veillerai à ce que vous receviez une juste récompense.'),
(5404,'La pierre du Fléau de corrupteur est l''insigne des seigneurs du Fléau. Tout être puissant occupant un poste d''autorité dans le Fléau en possède toujours une. Tuer une créature aussi malfaisante ferait sûrement avancer la cause de l''Aube d''argent, et toutes les bonnes causes !$B$BAu nom de l''Aube d''argent, je vous donnerai un jeton de bravoure en échange d''un seul de ces insignes. Soyez $gprudent:prudente; pour en obtenir un, $n : on ne plaisante pas avec des êtres aussi puissants.'),
(5406,'La pierre du Fléau de corrupteur est l''insigne des seigneurs du Fléau. Tout être puissant occupant un poste d''autorité dans le Fléau en possède toujours une. Tuer une créature aussi malfaisante ferait sûrement avancer la cause de l''Aube d''argent, et toutes les bonnes causes !$B$BAu nom de l''Aube d''argent, je vous donnerai un jeton de bravoure en échange d''un seul de ces insignes. Soyez $gprudent:prudente; pour en obtenir un, $n : on ne plaisante pas avec des êtres aussi puissants.'),
(5407,'La pierre du Fléau d''envahisseur est l''insigne des troupes d''élite du Fléau. On la trouve parfois sur les plus forts de leurs soldats postés dans les Maleterres. Tuer une telle créature est un véritable défi, mais un défi qu''il faut savourer quand on a pour mission de vaincre le mal.$B$BL''Aube d''argent offre actuellement un jeton de bravoure en échange de dix de ces insignes. Apportez-les-moi ici et je veillerai à ce que vous receviez une juste récompense.'),
(5408,'La pierre du Fléau de serviteur est l''insigne de la piétaille du Fléau. On la trouve parfois sur les plus faibles de leurs troupes postées dans les Maleterres, même si le mot « faibles » doit évidemment être pris avec des pincettes. Où qu''il soit, le Fléau ne doit jamais être sous-estimé.$B$BL''Aube d''argent offre actuellement un jeton de bravoure en échange de vingt de ces insignes ; un échange que je ferai avec plaisir, à condition que vous ayez gagné assez de pierres du Fléau !'),
(5421,'Je récompense tous ceux qui me rendent la vie un peu plus facile... J''aime en faire le moins possible, man !$B$BSous les quais, ici au village de Proie-de-l''ombre, j''ai plein de casiers à crustacés. Si t''as la gentillesse de faire mon travail et de me ramasser mes crustacés, je te récompenserai avec un truc qui te plaira... tu me suis, man ? Pour chaque lot de cinq crustacés que tu m''apportes, je te donnerai un beau poisson Ventre-sanglant !'),
(5508,'La pierre du Fléau de corrupteur est l''insigne des seigneurs du Fléau. Tout être puissant occupant un poste d''autorité dans le Fléau en possède toujours une. Tuer une créature aussi malfaisante ferait sûrement avancer la cause de l''Aube d''argent, et toutes les bonnes causes !$B$BAu nom de l''Aube d''argent, je vous donnerai un jeton de bravoure en échange d''un seul de ces insignes. Soyez $gprudent:prudente; pour en obtenir un, $n : on ne plaisante pas avec des êtres aussi puissants.'),
(5509,'La pierre du Fléau d''envahisseur est l''insigne des troupes d''élite du Fléau. On la trouve parfois sur les plus forts de leurs soldats postés dans les Maleterres. Tuer une telle créature est un véritable défi, mais un défi qu''il faut savourer quand on a pour mission de vaincre le mal.$B$BL''Aube d''argent offre actuellement un jeton de bravoure en échange de dix de ces insignes. Apportez-les-moi ici et je veillerai à ce que vous receviez une juste récompense.'),
(5510,'La pierre du Fléau de serviteur est l''insigne de la piétaille du Fléau. On la trouve parfois sur les plus faibles de leurs troupes postées dans les Maleterres, même si le mot « faibles » doit évidemment être pris avec des pincettes. Où qu''il soit, le Fléau ne doit jamais être sous-estimé.$B$BL''Aube d''argent offre actuellement un jeton de bravoure en échange de vingt de ces insignes ; un échange que je ferai avec plaisir, à condition que vous ayez gagné assez de pierres du Fléau !'),
(5519,'Il vous faut un autre costume, hein ? Bon, on dirait que je ne vais nulle part de sitôt ; apportez-moi les mêmes choses que la dernière fois, et je vous fabriquerai un autre costume d''ogre.'),
(5525,'On l''appelle la clé des fers gordok ; enfin, c''est comme ça que ces « gros rigolos » l''appellent. Je crois que n''importe quel ogre pourrait l''avoir, mais je ne sais pas si certains l''ont en particulier. Les gardes ont peut-être plus de chances d''en avoir une...$B$BMais qu''est-ce que je raconte, vous l''avez déjà, pas vrai ?! C''est elle, là ??!'),
(5529,'Allez à la Scholomance, $n. Éliminez ces jeunes dragons pestiférés avant qu''ils grandissent !'),
(5713,'Avez-vous vu la sentinelle Aynasha sur la route ? Elle est partie pour une mission importante mais elle n''est pas encore revenue.'),
(5723,'Où en est votre recherche du gouffre ? Et les troggs ?$B$BOn ne peut pas laisser cette menace perdurer : si elle continue, elle ne fera que nuire à nos frères orcs.'),
(5728,'Les avez-vous trouvés, $n ? Les chefs de la Lame ardente.$B$BJe savais que le Conseil des ombres cherchait à me prendre Orgrimmar et toute la Horde, mais je ne m''étais pas rendu compte qu''il était capable d''infiltrer la ville aussi vite. Cette bête a tant de bras... nous pouvons les couper jusqu''à l''épuisement, nous n''aurons pas avancé d''un pouce. Il va falloir que mes espions redoublent d''efforts.'),
(5821,'Pourquoi est-ce que je me retrouve à attendre cette maudite caravane ?$b$b<Le visage de Smeed s''éclaire.>$b$bAh oui, c''est elle qui paie les factures. Vous l''avez vue ?'),
(5882,'Posséder une balise cénarienne permet de voir un éclat d''âme corrompu sur les bêtes souillées qu''on abat pour le bien commun. Je broie ces éclats pour en faire un composant utilisable dans la fabrication du baume végétal cénarien. Nous utiliserons ce baume pour rendre la santé aux plantes corrompues.$B$BEn échange de ces éclats, je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(5883,'Si vous avez une balise cénarienne sur vous quand vous minez à Gangrebois, vous pourrez voir le vitriol souillé qui corrompt les filons de métal brut. Je sais purifier ce vitriol et le transformer en un composant qui entre dans la fabrication du baume végétal cénarien. Vous utiliserez ensuite ce baume sur les plantes sauvages qui ont besoin d''être sauvées.$b$bSi vous avez récolté du vitriol souillé, je vous donnerai du baume végétal cénarien que j''ai déjà préparé.'),
(5884,'Une balise cénarienne permet à un herboriste aguerri de repérer l''insidieuse gangrelierre, un produit malfaisant de la corruption de Gangrebois. Mon travail ici m''a appris à purifier la gangrelierre pour en faire un composant purifiant... utilisé dans ce que nous appelons désormais le baume végétal cénarien.$B$BQuand vous cueillez des plantes à Gangrebois, vous devriez trouver de la gangrelierre tant que vous avez la balise. En échange de ce que vous m''apporterez, je vous donnerai du baume végétal cénarien tout prêt.'),
(5885,'Une balise cénarienne permet à un dépeceur bien formé de repérer des lambeaux de peau souillée sur le gibier de Gangrebois. Je transforme ces lambeaux apparemment inutiles en une pâte épaisse qui sert d''accélérateur pour le baume végétal cénarien. Quand vous dépecez vos proies ici à Gangrebois, assurez-vous d''avoir une balise sur vous !$B$BQuand vous aurez récupéré des lambeaux souillés, apportez-les-moi et je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(5886,'La puissance d''un objet magique désenchanté se mesure à l''essence qu''il produit. J''ai trouvé un moyen de transformer l''essence brute utilisée par les enchanteurs en un composant adapté à la fabrication du baume végétal cénarien. Pas besoin de balise cénarienne pour cela : tout objet désenchanté qui donne des essences du Néant inférieures fera l''affaire.$b$bIl me suffit d''une seule essence du Néant inférieure ; en échange, je vous donnerai des baumes végétaux cénariens. Cette essence est extrêmement puissante : un tout petit peu suffit amplement ! '),
(5887,'Posséder une balise cénarienne permet de voir un éclat d''âme corrompu sur les bêtes souillées qu''on abat pour le bien commun. Je broie ces éclats pour en faire un composant utilisable dans la fabrication du baume végétal cénarien. Nous utiliserons ce baume pour rendre la santé aux plantes corrompues.$B$BEn échange de ces éclats, je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(5888,'Si vous avez une balise cénarienne sur vous quand vous minez à Gangrebois, vous pourrez voir le vitriol souillé qui corrompt les filons de métal brut. Je sais purifier ce vitriol et le transformer en un composant qui entre dans la fabrication du baume végétal cénarien. Vous utiliserez ensuite ce baume sur les plantes sauvages qui ont besoin d''être sauvées.$b$bSi vous avez récolté du vitriol souillé, je vous donnerai du baume végétal cénarien que j''ai déjà préparé.'),
(5889,'Une balise cénarienne permet à un herboriste aguerri de repérer l''insidieuse gangrelierre, un produit malfaisant de la corruption de Gangrebois. Mon travail ici m''a appris à purifier la gangrelierre pour en faire un composant purifiant... utilisé dans ce que nous appelons désormais le baume végétal cénarien.$B$BQuand vous cueillez des plantes à Gangrebois, vous devriez trouver de la gangrelierre tant que vous avez la balise. En échange de ce que vous m''apporterez, je vous donnerai du baume végétal cénarien tout prêt.'),
(5890,'Une balise cénarienne permet à un dépeceur bien formé de repérer des lambeaux de peau souillée sur le gibier de Gangrebois. Je transforme ces lambeaux apparemment inutiles en une pâte épaisse qui sert d''accélérateur pour le baume végétal cénarien. Quand vous dépecez vos proies ici à Gangrebois, assurez-vous d''avoir une balise sur vous !$B$BQuand vous aurez récupéré des lambeaux souillés, apportez-les-moi et je vous donnerai des baumes végétaux cénariens que j''ai déjà préparés.'),
(5891,'La puissance d''un objet magique désenchanté se mesure à l''essence qu''il produit. J''ai trouvé un moyen de transformer l''essence brute utilisée par les enchanteurs en un composant adapté à la fabrication du baume végétal cénarien. Pas besoin de balise cénarienne pour cela : tout objet désenchanté qui donne des essences du Néant inférieures fera l''affaire.$b$bIl me suffit d''une seule essence du Néant inférieure ; en échange, je vous donnerai des baumes végétaux cénariens. Cette essence est extrêmement puissante : un tout petit peu suffit amplement ! '),
(5943,'Vous savez, si cette caravane venait à disparaître, je serais ruiné ! Vous n''êtes pas $gporteur:porteuse; de mauvaises nouvelles au sujet de la caravane, hein ?$b$b<Smeed s''essuie le front.>$b$bMerci, déesse de la cupidité !'),
(5981,'Vous devez continuer à faire vos preuves, $n.'),
(6124,'Avez-vous accompli ce que vous a demandé Alanndarian Chant-de-nuit, à Auberdine ? Votre travail n''est pas terminé tant que ce n''est pas fait.'),
(6129,'Avez-vous accompli ce que vous a demandé Tonga Totem-runique, à la Croisée ? Votre travail n''est pas terminé tant que ce n''est pas fait.'),
(6131,'Continuez, $n. Si vous voulez gagner notre confiance, il vous faudra faire vos preuves.'),
(6143,'J''entends encore leurs voix appeler à l''aide quand les nagas ont déchaîné leur chaos sur nous. Si je n''avais pas ce mauvais genou, j''irais vous aider à tuer ces maudits nagas !$B$BVous êtes à peu près sûr de les trouver au fond des récifs de corail, sous la surface... à rôder... à comploter...'),
(6221,'Une fois que vous aurez gagné la confiance des Grumegueules, je suis sûr que nous pourrons faire quelque chose pour vous. Les Grumegueules n''oublient pas leurs alliés, surtout en des temps aussi sombres.'),
(6241,'Nous apprécions beaucoup ce que vous avez fait pour les Grumegueules, $n. Si vous persévérez, vous gagnerez sûrement la confiance et le respect de ma tribu.'),
(6482,'Avez-vous vu mon frère Ruul ? Il est parti dans la forêt il y a plusieurs jours et il n''est pas revenu...'),
(6544,'Torek a été envoyé en mission contre l''avant-poste d''Aile-argent. L''attaque a-t-elle réussi ?'),
(6545,'Alors c''est vous qui m''apportez mes ordres ? Toujours un plaisir de voir une nouvelle recrue pleine d''entrain et de volonté.$B$BVous avez intérêt à apprendre vite si vous voulez suivre le rythme ici. La menace des nagas grandit, $n. Depuis mon arrivée, j''ai observé plusieurs attaques contre cet avant-poste et organisé les défenses.$B$BMais si vous voulez prêter main-forte, parlez à l''un des autres ici, à l''avant-poste.'),
(6546,'Bien des dangers jalonnent ce chemin, $n. Mieux vaut vous en souvenir quand vous voyagez sur ces terres. La menace de l''Alliance est toute proche.$B$BNous faisons face à des ennemis sur tous les fronts. Les satyres sont une force redoutable et omniprésente dans l''est d''Orneval. J''ai aussi découvert que les nagas se sont emparés d''une vaste région d''Azshara.$B$BC''est bien de voir que nos effectifs continuent de grossir ; soyez $gprêt:prête; pour ce qui nous attend, $n.'),
(6547,'Ouvrez l''œil, $r. Les elfes se cachent souvent dans l''ombre...$B$BNous devons toujours rester vigilants. Nous avons travaillé très dur pour conquérir cette terre, et les elfes guettent la moindre occasion de nous la reprendre.$B$BJe suppose que vous avez mes prochains ordres de la part de Kadrak ?'),
(6581,'Tout droit de Cabestan, les lames de scie chanteguerre ! Eh oui, je les ai juste ici.$B$B... Mais vous avez quoi pour me payer ? Vous ne pouvez pas les prendre comme ça, vous savez ! Mon temps n''est pas gratuit !$B$BCe qu''il me faudrait vraiment, c''est une bonne arme à feu à emporter en voyage. Une fille doit pouvoir se défendre, pas vrai ? Il y a une arme qui me plaît beaucoup et je suis sûre qu''un ingénieur n''aurait aucun mal à la fabriquer.$B$BAlors, si vous m''apportez un tromblon mortel, je vous donnerai la cargaison de lames de scie. Marché conclu ?'),
(6642,'Le sombrefer, bien qu''abondant dans les Profondeurs, reste une marchandise précieuse au sein de la Confrérie. Les armes et armements sacrés de Ragnaros privilégient le sombrefer.$B$BPour chaque lot de 10 minerais de sombrefer que vous offrirez, la faveur de la Confrérie vous gagnerez.'),
(6643,'Malheur à ceux qui tentent le destin dans le Cœur du Magma. La mort y frappe vite, et le châtiment tombe sans pitié.$B$BBien des membres de la Confrérie ont péri en cherchant des noyaux ardents.$B$BOffrez 1 noyau ardent et la faveur de la Confrérie vous sera accordée.'),
(6644,'La Confrérie du thorium compatit à votre sort, $R. C''est pourquoi Lokthos a reçu le pouvoir de marchander.$B$BOffrez 1 noyau de lave et la faveur de la Confrérie vous sera accordée.'),
(6645,'Bien des recettes sacrées exigent la peau des animaux favoris de Ragnaros.$B$BOffrez 2 cuirs du Magma, prélevés sur les cadavres fumants des chiens du Magma du Cœur du Magma, et la faveur de la Confrérie vous sera accordée.'),
(6646,'Les larmes du seigneur du Feu sont une trouvaille bien rare.$B$BOffrez 1 sang de la montagne et la faveur de la Confrérie vous sera accordée. 
'),
(6701,'Cela fait des années que nous menons une guerre de tranchées contre le Syndicat. Ce qui leur manque en talent, ils le compensent par le nombre. Impossible d''en tuer assez vite pour faire baisser leurs effectifs de façon visible !$B$BNous avons découvert que le meilleur moyen de lutter contre leur nombre, c''est de dérober leurs emblèmes. Une fois son emblème volé, le membre déshonoré est « traité » en interne.$B$BFaites-leur les poches et rapportez-moi les emblèmes, à moi ou à l''un des autres gardes.$B$BCommencez par Fort-de-Durn, au sud d''ici.'),
(6741,'Il me faut plus de débris d''armure, $n ! Vous en avez ?'),
(6781,'$n, il nous faut plus de débris d''armure pour approvisionner nos troupes !'),
(6801,'Je viens des Pitons-du-Tonnerre, $r. Cairne en personne a veillé à ce que j''aide le clan Loup-de-givre en ces temps difficiles.$b$bMais ne perdons plus de temps. Vous devez abattre nos ennemis et m''apporter leur sang. Une fois qu''il y en aura assez, le rituel d''invocation pourra commencer.$b$bLa victoire sera assurée quand le seigneur élémentaire sera lâché sur l''armée Foudrepique.'),
(6822,'Votre succès au Cœur du Magma vous attend, $n.'),
(6825,'Nous devons préparer la nouvelle flotte de chevaucheurs de guerre, $r ! Mes chevaucheurs doivent frapper le champ de bataille central ; mais d''abord, je dois leur ouvrir l''appétit, les préparer à l''assaut.$b$bIl me faut assez de chair de soldat Foudrepique pour nourrir une flotte ! Des centaines de livres ! Vous pouvez vous en charger, non ? Allez-y !'),
(6826,'Vous avez bien travaillé, $n, mais nous ne faisons que commencer !$b$bMes chevaucheurs de guerre doivent goûter la chair de leurs cibles. Cela garantira une frappe chirurgicale contre nos ennemis !$b$bMa flotte est la deuxième plus puissante de notre commandement aérien. Elle frappera donc les plus puissants de nos adversaires. Pour cela, il lui faut la chair des lieutenants Foudrepique.$b$bFaites vite, $gsoldat:soldate; !'),
(6827,'J''ai été enfermé pendant des jours dans un trou à rats nain. Vous pouvez être sûr que je veux me venger !$b$bNous devons préparer soigneusement notre plan.$b$bD''abord, mes chevaucheurs de guerre ont besoin de cibles, des cibles prioritaires. Je vais devoir les nourrir avec la chair des commandants Foudrepique. Malheureusement, ces petites vermines sont retranchées loin derrière les lignes ennemies ! Vous avez du pain sur la planche.'),
(6846,'Mes troupes sont ravitaillées et prêtes à l''assaut. Il ne nous manque que les ordres de Noreg Foudrepique et je les envoie dans la mêlée !'),
(6861,'J''ai autant hâte que vous d''essayer mon déchiqueteur portable, $r, mais avant de fabriquer le kit, il me faut des matériaux, beaucoup de matériaux ! 

Plus précisément, il me faut une montagne de thorium, de mithril et de fer. Il me faudra aussi une scie à vapeur par unité. Il faudra aller les chercher à la scierie. 

Quand je fouinais par ici (avant ma capture), j''ai remarqué une pile de scies à vapeur au camp de bûcherons Foudrepique. 

Le maître ingénieur Zinfizzlex veut que vous lui apportiez ceci :'),
(6862,'J''ai autant hâte que vous d''essayer mon déchiqueteur portable, $r, mais avant de fabriquer le kit, il me faut des matériaux, beaucoup de matériaux ! 

Plus précisément, il me faut une montagne de thorium, de mithril et de fer. Il me faudra aussi une scie à vapeur par unité. Il faudra aller les chercher à la scierie. 

Quand je fouinais par ici (avant ma capture), j''ai remarqué une pile de scies à vapeur au camp de bûcherons Foudrepique. 

Le maître ingénieur Zinfizzlex veut que vous lui apportiez ceci :'),
(6881,'Le clan Loup-de-givre est protégé par une souillure d''énergie élémentaire. Leurs chamans jouent avec des puissances qui finiront par tous nous détruire si personne ne les arrête.$B$BLes dégâts sont devenus trop grands pour que le Cercle puisse les maîtriser ! Il faut appeler Ivus à notre secours.$B$BLes soldats Loup-de-givre portent des charmes élémentaires appelés cristaux de tempête. Nous pouvons nous servir de ces charmes pour invoquer Ivus. Partez récupérer ces cristaux, $n !'),
(6941,'Il faut s''occuper des unités d''élite Loup-de-givre qui gardent les lignes, $gsoldat:soldate; ! Je vous charge d''éclaircir les rangs de ce troupeau de sauvages. Rapportez-moi les médailles de leurs lieutenants et de leurs légionnaires. Quand j''estimerai qu''on s''est occupé de suffisamment de cette racaille, je lancerai la frappe aérienne.'),
(6942,'Mes griffons sont prêts à frapper les lignes de front, mais ils ne peuvent pas attaquer tant que ces lignes ne sont pas éclaircies.$B$BLes guerriers Loup-de-givre chargés de tenir le front portent fièrement des médailles de service sur la poitrine. Arrachez ces médailles de leurs cadavres pourris et rapportez-les ici.$B$BQuand le front sera suffisamment éclairci, je donnerai l''ordre de décoller ! La mort venue du ciel !'),
(6943,'Ils ont le moral à zéro, $gsoldat:soldate;. Depuis notre dernière frappe aérienne ratée contre la Horde, ils refusent de voler ! C''est à vous de leur redonner du cœur.$B$BRetournez sur le champ de bataille et frappez au cœur du commandement Loup-de-givre. Abattez leurs commandants et leurs gardiens. Rapportez-moi autant de leurs médailles que vous pourrez en fourrer dans votre sac ! Je vous le promets : quand mes griffons verront le butin et sentiront le sang de nos ennemis, ils voleront de nouveau ! Allez-y !'),
(7002,'Pendant que certains de nos soldats capturent des loups pour le maître des écuries, d''autres doivent fournir les choses simples dont la monte a besoin. Je parle de harnais, bien sûr.$B$BVous devez vous attaquer aux béliers sauvages de la région. Ces mêmes béliers que la cavalerie Foudrepique utilise comme montures !$B$BTuez-les et rapportez-moi leurs peaux. Quand nous en aurons rassemblé assez, nous fabriquerons des harnais pour les cavaliers. Les chevaucheurs de loup Loup-de-givre chevaucheront de nouveau !'),
(7026,'La brigade Foudrepique ne peut pas charger à cru ! Il nous faut des harnais pour nos montures ; après tout, nous ne sommes pas des sauvages.$B$BNous pourrions facilement tuer les béliers qui errent près de notre base pour obtenir le cuir nécessaire à un harnais, mais ce serait idiot. Nous avons besoin de ces béliers comme montures.$B$BVous devez frapper la base ennemie, tuer les loups de givre qu''ils utilisent comme montures et prendre leurs peaux. Rapportez-les-moi pour qu''on puisse fabriquer des harnais pour la cavalerie. Allez !'),
(7064,'J''aurais préféré mener ce combat seul, mais nous n''avons pas d''autre choix : il nous faut des alliés plus puissants, et les races d''Azeroth ont prouvé sans le moindre doute qu''elles peuvent surmonter de telles épreuves quand elles s''unissent. C''est donc vers vous que nous nous tournons.$B$BJ''espère seulement que cela suffira.$B$BZaetar, le frère de Remulos, a causé bien des souffrances en ce monde, et cela a fini par causer sa propre mort. J''espère seulement ne pas avoir causé d''autres morts en vous demandant de nous aider.'),
(7065,'Je sens tout le poids qu''il y a à imposer ma supplique aux races mortelles, mais nous n''avons pas d''autre choix. Les races d''Azeroth ont prouvé sans le moindre doute qu''elles peuvent surmonter de telles épreuves quand elles s''unissent ; c''est donc à elles que je demande de l''aide.$B$BJ''espère seulement que cela suffira.$B$BZaetar, le frère de Remulos, a causé bien des souffrances en ce monde, et cela a fini par causer sa propre mort. Il y a là une leçon pour nous tous, si nous sommes assez sages pour la voir.'),
(7163,'<Le maître de guerre Laggrond vous salue.>$b$bVotre heure est venue, $n. Vous avez beaucoup fait pour le clan Loup-de-givre et, ce faisant, vous avez gagné votre place non seulement comme $gsoldat:soldate; Loup-de-givre, mais aussi comme $gami:amie;.$b$bBien joué ! Présentez votre insigne d''$ginitié:initiée;.'),
(7164,'Content de vous revoir, $c. Je ne m''attendais pas à votre retour. Hélas, vous avez prouvé que vous êtes $gun soldat brave et honorable:une soldate brave et honorable; des Loup-de-givre.$b$bVotre heure est de nouveau venue, $n. Vous avez gagné un nouveau grade et, avec lui, un nouvel insigne qui marque votre ascension.$b$bPrésentez votre insigne.'),
(7165,'Tant de morts. Le sang inonde les champs. Et pourtant... Vous êtes $gvivant:vivante;... Vous avez tenu bon. Vous avez mené nos armées à bien des victoires. Pour cela, $gsoldat:soldate;, vous avez gagné un nouveau grade.$b$bPrésentez votre insigne.'),
(7166,'Vous rayonnez d''autorité et de puissance, $c. $gExalté:Exaltée; aux yeux des Loup-de-givre : l''ennemi tremble à la simple mention de votre nom.$b$bLevez-vous, $gHéros:Héroïne; des Loup-de-givre. Levez-vous et soyez $ghonoré:honorée; !$b$bPrésentez votre insigne.'),
(7167,'Drek''Thar chante vos louanges. Kalimdor bruisse des récits de vos exploits. Le chef de guerre rayonne : votre défense inébranlable de notre clan lui a beaucoup plu.$b$bVous avez gagné l''Œil de commandement.$b$bPrésentez votre insigne, $gcommandant:commandante; $n.'),
(7168,'La plupart ne vivent pas assez longtemps pour s''élever au-dessus de leur propre médiocrité. Vous avez prouvé que vous êtes $gun soldat exemplaire:une soldate exemplaire;, $c. Le moment est venu.$B$BPrésentez votre insigne.'),
(7169,'Toute la base bruisse de vos exploits au champ de la Discorde ! Vous avez porté de rudes coups à notre ennemi, au point de briser son moral ! Pour cela, vous avez gagné un grade d''honneur parmi les Foudrepique.$B$BPrésentez votre insigne.'),
(7170,'Il faut que je sache, $n. Quand vous regardez l''ennemi droit dans les yeux, y voyez-vous de la peur ? Est-ce qu''ils tremblent en votre présence ? Ils doivent comprendre qu''ils sont vaincus !$B$BVous avez gagné la vénération de la Garde. Présentez votre insigne !'),
(7171,'Devant moi se tient $gun héros exalté:une héroïne exaltée; de l''Alliance.$B$B<Le lieutenant Haggerdin salue.>$B$BRares sont ceux qui ont gagné un tel grade parmi les Foudrepique. J''ai vu l''ennemi tomber devant vous. J''ai vu sa résolution s''effondrer en votre présence. Quand vous entrez dans la mêlée, vous devenez la lueur d''espoir de nos forces !$B$BPrésentez votre insigne.'),
(7172,'Faites-leur entendre votre voix, $gcommandant:commandante; $n ! Qu''ils connaissent la peur. Montrez-leur la puissance que les Foudrepique ont dans leurs rangs !$B$BPrésentez votre insigne.
'),
(7281,'Comme il doit souffrir de rester parmi les vivants alors que son frère bien-aimé s''est élevé à la perfection.'),
(7282,'C''est le cœur lourd que je donne un tel ordre, $gsoldat:soldate;.'),
(7301,'Quelque chose qui pourrait m''intéresser ?'),
(7302,'Où en est la chasse, $gsoldat:soldate; ?'),
(7341,'Salutations, $r. Je suis Kolark, chasseur de primes des Pitons-du-Tonnerre. J''ai parcouru une grande partie du monde et j''ai vu bien des choses.$B$BMes voyages à travers les mers du Sud m''ont permis de découvrir ces merveilleuses flèches à pointe de thorium. Hélas, j''ai une réserve infinie de flèches mais je n''ai plus de balles. Bah, aucun tauren qui se respecte ne se laisserait voir avec un arc fragile. Ces flèches ne servent à rien !$B$BJe vous propose un échange : des balles en thorium contre mes flèches à pointe de thorium, à quantité égale. Marché conclu ?'),
(7342,'Vous vous rendez compte de cette camelote ?! La dernière livraison de munitions de Kharanos a été bâclée ! Tout ce qu''on a comme munitions, ce sont ces flèches fragiles qui ne servent à rien ! Qu''est-ce que je vais bien pouvoir faire de 500 000 flèches à pointe de thorium ?$B$BJe vais vous dire, gamin. Si vous m''apportez des balles en thorium, je vous les échange contre des flèches à pointe de thorium, une pour une ! Marché conclu ?'),
(7361,'Ils cherchent à nous exterminer ? C''est eux qui seront exterminés.'),
(7362,'Peu m''importe d''où viennent les poils, $R.'),
(7363,'Oui, c''est vrai. Mon frère est un humain. Quelle honte... Une tache sur mon dossier presque immaculé.'),
(7364,'Faites-les boiter, $n. Ils doivent apprendre que le peuple gnome ne se laisse pas malmener !'),
(7365,'Je sens encore la puanteur de ces trolls.'),
(7366,'Benedictus ! Je ne suis qu''un grain de poussière dans l''ombre de sa grandeur. Gloire à lui !'),
(7382,'Avez-vous tué Korra le Ragesang, $c ? Les éclaireurs l''ont signalé aux alentours du champ de la Discorde.'),
(7385,'Vous pouvez offrir de plus grandes quantités du sang prélevé sur nos ennemis. J''accepterai volontiers des offrandes au gallon, $n.'),
(7386,'Il peut arriver que vous restiez engagé dans la bataille pendant des jours ou des semaines. Pendant ces longues périodes, vous risquez d''amasser de gros amas de cristaux de tempête des Loup-de-givre.$B$BLe Cercle accepte de telles offrandes, $n. 
'),
(7401,'Je fais dans l''ironie en gros, $gsoldat:soldate;.'),
(7402,'Il vous faut une pince pour arracher les dents ?'),
(7421,'Ils cherchent à nous exterminer ? C''est eux qui seront exterminés.'),
(7422,'Peu m''importe d''où viennent les poils, $R.'),
(7423,'Oui, c''est vrai. Mon frère est un humain. Quelle honte... Une tache sur mon dossier presque immaculé.'),
(7424,'Faites-les boiter, $n. Ils doivent apprendre que le peuple gnome ne se laisse pas malmener !'),
(7425,'Je sens encore la puanteur de ces trolls.'),
(7426,'Benedictus ! Je ne suis qu''un grain de poussière dans l''ombre de sa grandeur. Gloire à lui !'),
(7427,'Je fais dans l''ironie en gros, $gsoldat:soldate;.'),
(7428,'Il vous faut une pince pour arracher les dents ?'),
(7429,'On l''appelle la clé des fers gordok ; enfin, c''est comme ça que ces « gros rigolos » l''appellent. Je crois que n''importe quel ogre pourrait l''avoir, mais je ne sais pas si certains l''ont en particulier. Les gardes ont peut-être plus de chances d''en avoir une...$b$bMais qu''est-ce que je raconte, vous l''avez déjà, pas vrai ?! C''est elle, là ??!'),
(7487,'Sauter par l''ouverture maintenant pourrait finir en catastrophe... pour vous.'),
(7653,'Pour les plans de ceinture, il m''faudra 20 barres de thorium.'),
(7654,'Pour les plans de bottes, il m''faudra 40 barres de thorium. Ouais, 40. Vous allez pleurer ? Vous voulez un mouchoir ?$B$B<Derotain rit.>'),
(7655,'Pour les plans de brassards, il m''faudra 20 barres de thorium.$B$BÇa va, mon gars ? Vous devenez tout rouge.'),
(7656,'Pour les plans de plastron, il m''faudra 60 barres de thorium.$B$B$BOh là là, ça recommence. Vous allez courir voir vos dieux bleus en leur demandant pourquoi ils vous ont abandonné ?!? Endurcissez-vous, mauviette ! Personne n''a jamais dit que la vie était juste.'),
(7657,'Donnez-moi 50 barres de thorium et les plans de heaume sont à vous.'),
(7658,'Donnez-moi 60 barres de thorium et les plans de jambières sont à vous.$B$BJe sais, je vous ruine ! On me l''a déjà faite cent fois, alors gardez vos jérémiades, gringalet.'),
(7659,'Pour les plans d''épaulières, il m''faudra 20 barres de thorium.'),
(7736,'Ne gaspillons pas mon précieux temps en bavardages, $r. Il est temps de nous concentrer sur la reconstitution de notre réserve de fondant ardent, qui s''amenuise.$B$BVoici ce qu''il me faut de votre part :$B$B* Des écailles d''incendosaure.$B$B* Du sang-royal.$B$B* Du charbon.$B$BJe prendrai tout ce que vous pourrez m''offrir !$B$BEt vous avez intérêt à faire vite si vous voulez vous faire bien voir de la Confrérie.'),
(7737,'Vous avez gravi les échelons de la hiérarchie de la Confrérie, $R. Nous commençons à vous regarder d''un œil favorable. Quel exploit ! $B $BSi vous voulez plus de travail et gagner davantage de respect parmi nous, écoutez bien.$B $BNous pouvons raffiner le fondant ardent en ajoutant au mélange un simple résidu de sombrefer. On trouve ce résidu de sombrefer dans les profondeurs de Rochenoire.'),
(7788,'Avez-vous combattu au goulet des Chanteguerre et défendu le fort d''Aile-argent ?'),
(7789,'Le sang de nos ennemis est une marque d''honneur. Portez-vous une telle marque ?'),
(7791,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance de Hurlevent pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7792,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance de Darnassus pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7793,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7794,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue à Hurlevent, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7795,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7796,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7798,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7799,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue à Darnassus, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7800,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7801,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7802,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance de Forgefer pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7803,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7804,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue à Forgefer, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7805,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7806,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7807,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance des Exilés de Gnomeregan pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7808,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7809,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue auprès des gnomes de Gnomeregan, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7811,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7812,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7813,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance de Fossoyeuse pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7814,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7817,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue à Fossoyeuse, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7818,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7819,'Rebonjour, $n ! Notre besoin d''étoffe runique est constant, et des ressources supplémentaires sont toujours les bienvenues si vous êtes $gdisposé:disposée; à vous en séparer. Pour un lot supplémentaire de vingt étoffes runiques, je veillerai à ce que vos efforts continus en faveur de Fossoyeuse soient reconnus.$B$BDès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7820,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance des Pitons-du-Tonnerre pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7821,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7822,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue aux Pitons-du-Tonnerre, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7823,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7824,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7825,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7826,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance d''Orgrimmar pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7827,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7828,'Montrez-leur la puissance des Vengebroche !'),
(7829,'Chassez les pensées impures de votre esprit, $r. Ne faites plus qu''un avec la nature sauvage !'),
(7831,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue à Orgrimmar, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7832,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7833,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance des trolls Sombrelance pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7834,'Comme pour la plupart des autres tissus, nos stocks de soie sont au plus bas. Nos réserves sont telles qu''il ne nous faudrait que soixante étoffes de soie de votre part en tout ; nous devrions pouvoir atteindre notre objectif avec le soutien des autres.$B$BUn don aussi généreux que de la soie, si je puis me permettre, améliorerait certainement votre réputation dans la communauté ! Si vous avez les soixante étoffes de soie sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7835,'Le tisse-mage commence à manquer, et votre aide serait la bienvenue pour reconstituer nos stocks ! En comptant sur l''ensemble de la communauté, il ne nous faudrait qu''un don de 60 étoffes de tisse-mage de votre part pour atteindre notre objectif. Une telle générosité ne passerait pas inaperçue auprès des trolls Sombrelance, je vous l''assure !$B$BSi vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(7836,'$n, vous avez énormément contribué à notre collecte d''étoffes. Alors que nous travaillons dur pour reconstituer nos réserves, un type d''étoffe reste en quantité critique : l''étoffe runique. Nous en avons terriblement besoin, et nous espérons que vous pourrez nous aider comme vous l''avez fait par le passé !$b$bSi vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(7837,'Dès que vous serez $gprêt:prête; à remettre le lot d''étoffes runiques, je l''accepterai.'),
(7838,'Tonnerre de Brest, marin d''eau douce ! Apporte-moi 12 colifichets du maître de l''arène et tu seras grand maître de l''arène de Gurubashi ! Arrrr !'),
(7861,'Vous apportez des nouvelles de Jintha''alor ?'),
(7871,'Avez-vous combattu au goulet des Chanteguerre et défendu le fort d''Aile-argent ?'),
(7872,'Avez-vous combattu au goulet des Chanteguerre et défendu le fort d''Aile-argent ?'),
(7873,'Avez-vous combattu au goulet des Chanteguerre et défendu le fort d''Aile-argent ?'),
(7874,'Le sang de nos ennemis est une marque d''honneur. Portez-vous une telle marque ?'),
(7875,'Le sang de nos ennemis est une marque d''honneur. Portez-vous une telle marque ?'),
(7876,'Le sang de nos ennemis est une marque d''honneur. Portez-vous une telle marque ?'),
(7881,'À la foire de Sombrelune, on marche beaucoup. On marche d''un site de foire à l''autre... en fait, vous ne nous verrez jamais assis au travail ! Pas étonnant qu''on use autant de bottes ! Il nous faut des bottes à la fois solides et élégantes, et les bottes en cuir estampé font plutôt bien l''affaire.$B$BVous ! Vous êtes $gun travailleur:une travailleuse; du cuir ; fabriquez-moi des bottes en cuir estampé et je vous donnerai un ticket de la foire de Sombrelune pour votre peine.'),
(7882,'Nos forains ne se contentent pas de balayer les déchets et de planter des piquets ! Ils aident aussi à garder la fête foraine pendant ses déplacements et, pour ça, ils ont toujours besoin de bons pourpoints d''armure bien solides.$B$BSi vous fabriquez des armures en cuir robuste et que vous me les apportez, je veillerai à ce qu''elles arrivent aux bonnes personnes. Je vous donnerai aussi des tickets de la foire de Sombrelune en échange. '),
(7883,'Yebb Nebblegear veut ajouter de nouveaux talents à son spectacle, et il cherche partout le plus grand gnome du monde. Vous connaissez des gnomes de taille considérable ?$B$BBien avant de trouver le gnome, il veut que son costume soit prêt. Je pense qu''un harnais barbare ferait une bonne base pour le costume ; vous pouvez en fabriquer quelques-uns et me les apporter ? Faites-le et j''aurai une pile de tickets de la foire de Sombrelune pour vous...'),
(7884,'Yebb travaille à d''autres attractions pour son zoo, dont des demeures humides et marécageuses pour un garçon élevé par des crocilisques, et peut-être pour un murloc. Il nous faudra de bonnes jambières bien étanches pour ne pas être trempés pendant le montage et le démontage. Pour ce travail, je pense que des jambières en écailles de tortue feront l''affaire.$B$B$n, vous pouvez fabriquer ces jambières ? Si vous le faites, une grosse pile de tickets de la foire de Sombrelune sera votre récompense...'),
(7885,'Vous ne vous en rendez peut-être pas compte, mais tenir une fête foraine itinérante coûte cher ! Tout s''use si vite que c''est un miracle qu''on fasse des bénéfices.$B$BÀ cause de tous ces coûts cachés, on cherche toujours à entretenir notre matériel au moindre prix. Nos tentes, par exemple, se déchirent régulièrement, mais j''ai découvert que les nécessaires d''armure en cuir font d''excellentes rustines. Vous pouvez m''en trouver et me les apporter ? On économiserait un paquet ! Faites-le et j''ai une poignée de tickets de la foire de Sombrelune pour vous...'),
(7889,'Être la femme la plus forte du monde, ça demande beaucoup de travail ! Mes poids deviennent trop légers et si je veux rester en forme, il m''en faudra d''autres !$B$BVous pourriez m''apporter des pierres de lest ? Si vous le faites, je vous donnerai un ticket de la foire de Sombrelune.'),
(7890,'Pour m''entraîner, j''aime glisser un bâton entre de lourdes pierres de meule, puis soulever le bâton au-dessus de ma tête. Ce n''est pas facile, mais on ne devient pas la femme la plus forte du monde, comme moi, en restant assise !$B$BVous pouvez m''aider ? Il me faut d''autres pierres de meule ; apportez-m''en et je vous les échangerai contre des tickets de la foire de Sombrelune.'),
(7891,'Je prépare un nouveau costume pour le jour où j''aurai mon propre stand en tant que femme la plus forte du monde ! Pour l''instant, je cherche des brassards à porter. Ils ne doivent pas couvrir grand-chose, parce que les gens veulent voir mes muscles, mais j''ai quand même envie d''un peu de couleur, vous voyez ?$B$BQue diriez-vous de brassards en fer vert, $n ? Vous pouvez m''en fabriquer ? Si oui, j''ai tout un tas de tickets de la foire de Sombrelune pour vous.'),
(7892,'Pour mon numéro de femme la plus forte du monde, je compte accepter des objets du public et les écraser avec une grosse masse noire !$B$BVous pouvez me fabriquer une grosse masse noire, $n ?'),
(7893,'$n, dans ma quête pour devenir la femme la plus forte du monde, j''ai parcouru le monde et appris les secrets de la musculation auprès de lointains maîtres des poids, de gourous de la force et de manuels anciens. Je connais maintenant des exercices interdits qui tueraient les faibles et estropieraient les non-initiés !$B$BCes prouesses de force et de condition physique exigent un entraînement avec les pierres de meule les plus denses. $n, vous pouvez trouver ou fabriquer des pierres de meule et me les apporter ? Je vous donnerai des tickets si vous le faites...'),
(7894,'Yebb prépare une nouvelle attraction pour le Zoo bizarre, une attraction qui rendra les gens fous d''émerveillement et de plaisir ! Mais il faudra beaucoup de travail, et beaucoup de matériaux...$B$BY compris des modulateurs en cuivre. Il nous faut plein de modulateurs pour les pièces mécaniques de l''attraction. Apportez-moi des modulateurs en cuivre et je vous les échangerai contre un ticket de la foire de Sombrelune.'),
(7895,'Mon nouveau stand sera un spectacle à voir, oui monsieur ! Un spectacle à voir, et... pour quelques chanceux, à toucher !$B$BJ''entends déjà les gadgets vrombissants en bronze chanter leur chant d''extase mécanique tandis que les clients s''approchent de mon stand pour tester leur adresse !$B$BAh... il ne me manque plus que les gadgets eux-mêmes pour concrétiser mon rêve. Je vous en prie, $n, apportez-moi des gadgets vrombissants en bronze... et des tickets de la foire de Sombrelune seront à vous !'),
(7896,'Quand mon stand sera enfin prêt à tourner, je voudrai faire de la publicité ! Et quelle meilleure publicité que des feux d''artifice ?$B$BBon, certains diront que l''odeur d''un chaudron où bouillonnent les têtes de vos ennemis attire mieux les foules, mais... nous sommes en compagnie mixte. Alors ce sera des feux d''artifice !$B$BApportez-moi des feux d''artifice verts, $n, et j''ai une grosse poignée de tickets de la foire de Sombrelune pour vous.'),
(7897,'La principale raison pour laquelle je ne peux pas ouvrir mon stand, c''est que... tout est cassé ! Il me faut des kits de réparation mécanique pour réparer tout ce bazar !$B$BVous pouvez m''apporter ces kits, $n ? Je vous les échange... des kits contre des tickets de la foire de Sombrelune. Qu''en dites-vous ?'),
(7898,'Yebb Nebblegear, comme moi, prépare une future attraction. Elle est si extraordinaire, d''après Nebb, qu''elle attirera des gens du monde entier... et qu''elle nous rendra tous très, très riches !$B$BIl dit qu''il lui faut des gadgets en thorium pour la construire, et il veut que je les rassemble pour lui. Alors, qu''en dites-vous, $n ? Vous savez où trouver des gadgets en thorium ? Si vous êtes $gingénieur:ingénieure;, vous pouvez en fabriquer ? Vous voulez les échanger contre des tickets de la foire de Sombrelune ?'),
(7899,'Première leçon pour attirer les foules : les appâter avec des gadgets et des babioles ! Vous pouvez m''aider ?$B$BIl me faut de petites pattes duveteuses comme lots. Vous en trouverez sur les félins des Tarides ou de Sombrivage...$B$BApportez-moi des pattes et je vous les échangerai contre un ticket de la foire de Sombrelune.'),
(7900,'Les enfants adorent les jouets ! Et quelle que soit leur race, j''ai remarqué que tous les enfants adorent les peluches toutes douces faites avec des peaux d''ours déchirées !$B$BVous trouverez ces peaux sur les ours d''Orneval ou de Hautebrande. Apportez-m''en un tas et gagnez un tas de tickets de la foire de Sombrelune !'),
(7901,'C''est fou ce à quoi les gens accordent de la valeur ! Prenez par exemple un bâton en bois avec une queue touffue et douce attachée au bout. Vous et moi, on pourrait penser que ça ne vaut pas grand-chose... mais si vous donnez à ce bout de camelote un joli nom comme « Queue de poil sauvage » et que vous le mettez dans une belle boîte, les gens penseront que ça a de la valeur. Les déchets deviennent des trésors !$B$BApportez-moi des queues douces et touffues prises sur les loups de Désolace et des Terres ingrates, et je vous donnerai des tickets de la foire de Sombrelune.'),
(7902,'L''imagination est une chose incroyable. Elle peut faire passer la plus petite colline pour la plus haute montagne. Elle peut faire croire que l''ombre la plus anodine est projetée par un horrible cauchemar !$B$BÀ la foire de Sombrelune, nous laissons l''imagination de nos visiteurs s''épanouir ! Mais pour l''aider un peu... il faut parfois ruser.$B$BIl me faut des plumes éclatantes pour l''une de mes attractions. Vous en trouverez sur les oiseaux des régions les plus dangereuses d''Azeroth. Apportez-moi ces plumes et de nombreux tickets seront à vous !'),
(7903,'Vous vous êtes déjà retrouvé à errer dans une grotte, tard le soir, en quête d''aventure ? Oui ? Vraiment ? Alors vous avez vu ces yeux inquiétants de chauves-souris qui vous fixent de là-haut, en attendant que vous baissiez votre garde pour vous sucer le sang !$B$BÇa fait peur, non ? Bien sûr ! Les yeux de chauve-souris font peur, c''est indéniable !$B$BVous voulez bien m''apporter des yeux de chauve-souris maléfique, $n ? J''en ai besoin pour... quelque chose que je conçois. Quelque chose d''effrayant.$B$BVous en trouverez sur les chauves-souris des Maleterres de l''Est.'),
(7930,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7931,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7932,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7933,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7934,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7935,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7936,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7939,'$n, merci pour toute l''aide que vous m''avez apportée. Je ne vous remercierai jamais assez !$B$BMême si mon besoin n''est plus aussi grand... si vous m''apportez d''autres pierres de meule denses, j''ai encore des tickets de la foire de Sombrelune pour vous.'),
(7940,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(7941,'$n, je dois vous remercier pour toute votre aide. J''ai largement de quoi faire, en grande partie grâce à vous, mais si vous voulez m''apporter d''autres nécessaires d''armure, je vous les échangerai volontiers contre des tickets de la foire de Sombrelune.'),
(7942,'$n, vous avez été si $gbon:bonne; avec nous, à m''apporter des marchandises sans jamais vous lasser. Vous avez ma gratitude éternelle !$B$BMême si notre besoin de gadgets en thorium n''est plus aussi grand qu''avant, vous pouvez encore me les apporter et je les échangerai volontiers contre des tickets de la foire de Sombrelune.'),
(7943,'$n, l''attraction que je conçois sera l''événement le plus effrayant depuis l''invasion de Gnomeregan ! Et c''est en grande partie grâce à vous et à toutes les babioles que vous m''avez apportées. Merci, merci mille fois !$B$BJe n''ai plus besoin de grand-chose, mais... si vous m''apportez d''autres yeux de chauve-souris maléfique pris sur les chauves-souris des Maleterres de l''Est... j''aurai peut-être d''autres tickets de la foire de Sombrelune pour vous.'),
(7946,'Je suis tellement content que Jubjub ne soit plus perdue. Elle adore tellement la bière Sombrefer que quand je n''en ai plus eu... elle s''est enfuie pour en trouver !$B$BMaintenant que Jubjub est revenue, je veux autant de bière que possible ! Je ne veux pas qu''elle s''enfuie de nouveau !$B$BVous avez de la bière Sombrefer ? Si oui, je vous échange un des œufs de grenouille de Jubjub contre une chope...'),
(7981,'Approchez, approchez ! Si vous avez des tickets de la foire de Sombrelune à échanger, dites-le ! Vous pouvez échanger des tickets de différentes valeurs contre des lots merveilleux et fantastiques. Ne soyez pas $gtimide:timide;, tentez votre chance !'),
(8042,'C''est bon de vous voir en bonne santé, $n. Les batailles glorieuses que vous avez menées touchent toute vie sur cette planète. Hakkar ne doit jamais quitter l''enceinte de Zul''Gurub, sinon le monde s''effondrera sous son immense voracité.$b$bDonnez-moi votre talisman et j''en amplifierai la force. Servez-vous de la Force de Mugamba pour châtier nos ennemis !'),
(8043,'$gMaître:Maîtresse; $n, vous voilà de retour ! Molthor a informé le roi de vos exploits. Votre nom est connu jusque dans les mers du Sud. Peut-être deviendrez-vous un jour $gun:une; $c de légende, une histoire pour les siècles.$b$bDonnez-moi votre talisman pour que je puisse encore en amplifier la puissance.'),
(8044,'Le roi Rastakhan vous salue, $gmaître:maîtresse; $n. Un tel honneur n''a jamais été accordé à quelqu''un d''extérieur à la tribu Zandalar.$b$b<Jin''rokh s''incline.>$b$bDonnez-moi votre talisman pour que je puisse l''améliorer une fois de plus. Sachez que la Rage de Mugamba est désormais intimement liée à votre âme. '),
(8046,'J''ai peut-être jugé trop vite, $c. Il semble que votre foi aveugle en cette Lumière ait finalement une certaine valeur.$B$BDonnez-moi votre marque et j''en amplifierai la puissance.'),
(8047,'Je dois l''avouer, je ne pensais pas que vous auriez la détermination de mener cette cause à bien, $c. Les Zandalar vous considèrent désormais comme $gun allié:une alliée; inestimable. Bien joué, vraiment.$B$BDonnez-moi votre marque et j''en amplifierai encore la puissance.'),
(8048,'Le roi a reconnu votre existence, $c. Vous êtes $gle premier:la première; de votre espèce à être $gaccepté:acceptée; par Rastakhan comme $gun véritable allié:une véritable alliée; des Zandalar.$B$BVos efforts seront grandement récompensés. Présentez votre marque et j''y appliquerai l''amplification finale.'),
(8050,'Bienvenue, $gprêtre:prêtresse;. L''Œil de Zuldazar palpite d''énergie. Vous êtes $gprêt:prête; à passer à l''étape suivante. Donnez-moi le talisman et je procéderai à l''imprégnation.'),
(8051,'Les récits de vos combats contre les Gurubashi sont murmurés par les vents, $gprêtre:prêtresse;. Même la royauté commence à parler de vos exploits. On raconte que le roi Rastakhan a même cité votre nom.$B$BLe moment est venu d''imprégner l''Œil. Donnez-moi le talisman et je m''en chargerai.'),
(8052,'Si seulement nous en avions dix mille comme vous, $n. Les armées de Hakkar seraient dispersées aux quatre vents en un clin d''œil.$b$b<Al''tabim soupire.>$b$bEnfin, l''Œil est prêt à révéler tout son potentiel. Donnez-le-moi.'),
(8080,'Vous avez les marques d''honneur, $n ? La Ligue d''Arathor ne peut pas livrer une bataille digne de ce nom sans elles...'),
(8081,'$n, la Ligue d''Arathor vous confie une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8102,'Bon retour, $c. Je vois que le caillou a beaucoup servi. Bien des ennemis sont tombés sous vos pouvoirs d''un autre monde. Leur souffrance a été grande. Il est temps que j''augmente la puissance du caillou. Donnez-le-moi. '),
(8103,'Les Hakkari vous craignent, $n. Ils parlent d''horreurs dont ils croyaient seul capable leur dieu sans visage. Vous les avez brûlés avec la force de Kajaro. Ils connaissent désormais la peur en deux endroits.$b$bIl est temps de renforcer encore le caillou. Donnez-moi le talisman.'),
(8104,'Donnez-moi le talisman, $n. Je dois vous montrer quelque chose.'),
(8105,'$n, vous n''avez pas encore attaqué les quatre bases. Revenez me voir quand vous aurez rempli vos objectifs.'),
(8107,'L''honneur se gagne chez les trolls Zandalar, $n. Avec l''honneur viennent les récompenses : l''amitié, l''alliance...$b$bDonnez-moi le talisman pour que je puisse en augmenter la puissance.'),
(8108,'Je suis prêt pour vous, $c. Une fois de plus, je vais améliorer votre talisman. Je vous demande seulement de continuer à détruire Hakkar et ses serviteurs.$b$bDonnez-moi le talisman.'),
(8109,'Appelez vos démons, $c. Qu''ils se baignent dans l''énergie de la Souillure de Kezan. Commandez-les sur le champ de bataille ! Décimez l''ennemi !$b$bOui... Le moment est venu d''appliquer l''amélioration finale à la Souillure de Kezan. Donnez-moi le talisman.'),
(8111,'Hé, man ! Content de te revoir. La tribu parle de comment t''as tué les Hakkari et tout ça. Molthor m''a donné le feu vert pour ajouter du mojo à ton talisman. Donne-le-moi et Maywiki va l''améliorer.'),
(8112,'Comment va ce talisman, man ? On dirait qu''il est temps d''ajouter un peu de magie et de mojo à ses feuilles. Il lui faut un peu de floraison dans sa fanaison. Donne-le-moi et Maywiki va te l''arranger.'),
(8113,'$n ! Ça fait longtemps que je t''ai pas vu. Tu savais que le roi Rastakhan en personne m''a donné l''ordre d''ajouter la touche finale de mojo et de magie à ton talisman ? C''est vrai, man ! J''y aurais pas cru si je l''avais pas vu de mes propres yeux. Donne-le-moi.'),
(8117,'Bonne nouvelle, $n. Molthor chante tes louanges ces temps-ci. Il dit que tu deviens $gun vrai héros:une vraie héroïne; des Zandalar.$b$bIl dit aussi à Maywiki de polir encore ton orbe ! Donne-le-moi pour que Maywiki fasse briller la vision.'),
(8118,'Sha-man ! Maywiki a fait une blague !$b$b<Maywiki rit.>$b$bAlors, tu te sers des esprits et des éléments contre nos ennemis à Zul''Gurub, hein ? Loués soient les esprits !$b$bMaywiki va faire briller ton orbe. Donne-le-moi, $n.'),
(8119,'<Maywiki montre votre talisman du doigt.>$b$bRegarde-le, $n ! Il est vivant. Les esprits dansent autour de l''orbe.$b$bDonne-le à Maywiki pour qu''elle fasse un dernier réglage.'),
(8123,'Qu''y a-t-il, $R ? Vous avez les marques d''honneur ? Retournez au bassin Arathi, tuez la vermine de l''Alliance et emparez-vous de ses ressources pour la Dame noire !'),
(8124,'$n, les Profanateurs vous confient une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8142,'Impressionnant, $n. Vous avez pour tuer un don que je n''ai pas senti chez quelqu''un d''autre depuis bien des années. Même Molthor sait ce que vous avez fait pour les Zandalar. Il est temps d''améliorer encore votre talisman. Donnez-le-moi.'),
(8143,'Je sens que vous avez infligé d''innombrables pertes aux Hakkari, $n. Vous portez la puanteur de leur mojo.$b$bJe suppose que le talisman de l''Ombre a aidé à les décimer ? Donnez-le-moi et laissez-moi en augmenter la puissance.'),
(8144,'Il aspire à grandir, $n. Le talisman s''est imprégné de tout ce que vous avez accompli. Les milliers de cadavres de trolls qui jonchent Zul''Gurub ont nourri sa puissance. Donnez-le-moi et j''y apporterai l''amélioration finale.'),
(8146,'Ah, $n, c''est bon de vous sentir de nouveau.$B$B<Falthir sourit.>$B$BPardonnez mon sens de l''humour. Il peut être bien nauséabond parfois.$B$BJe sens que vous avez causé de grandes souffrances à nos ennemis. Les forces de Hakkar crient votre nom avec colère. C''est excellent.$B$BVous avez mérité un nouveau tissage sur votre talisman. Donnez-le-moi.'),
(8147,'Ah, $n, c''est bon de vous sentir de nouveau.$b$b<Falthir sourit.>$b$bPardonnez mon sens de l''humour. Il peut être bien nauséabond parfois.$b$bJe sens que vous avez causé de grandes souffrances à nos ennemis. Les forces de Hakkar crient votre nom avec colère. C''est excellent.$b$bVous avez mérité un nouveau tissage sur votre talisman. Donnez-le-moi.'),
(8148,'Molthor transmet un message du roi Rastakhan, $n. La cour royale est très impressionnée par la façon dont vous avez décimé les forces hakkari. Je dois vous accorder le tissage final de votre talisman. Donnez-le-moi.'),
(8154,'Vous avez les marques d''honneur, $n ? La Ligue d''Arathor ne peut pas livrer une bataille digne de ce nom sans elles...'),
(8155,'Vous avez les marques d''honneur, $n ? La Ligue d''Arathor ne peut pas livrer une bataille digne de ce nom sans elles...'),
(8156,'Vous avez les marques d''honneur, $n ? La Ligue d''Arathor ne peut pas livrer une bataille digne de ce nom sans elles...'),
(8157,'$n, la Ligue d''Arathor vous confie une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8158,'$n, la Ligue d''Arathor vous confie une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8159,'$n, la Ligue d''Arathor vous confie une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8160,'Qu''y a-t-il, $R ? Vous avez les marques d''honneur ? Retournez au bassin Arathi, tuez la vermine de l''Alliance et emparez-vous de ses ressources pour la Dame noire !'),
(8161,'Qu''y a-t-il, $R ? Vous avez les marques d''honneur ? Retournez au bassin Arathi, tuez la vermine de l''Alliance et emparez-vous de ses ressources pour la Dame noire !'),
(8162,'Qu''y a-t-il, $R ? Vous avez les marques d''honneur ? Retournez au bassin Arathi, tuez la vermine de l''Alliance et emparez-vous de ses ressources pour la Dame noire !'),
(8163,'$n, les Profanateurs vous confient une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8164,'$n, les Profanateurs vous confient une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8165,'$n, les Profanateurs vous confient une mission permanente : retourner au bassin Arathi, vous procurer d''autres caisses de ressources et me les rapporter.'),
(8184,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8185,'Zanza peut créer les anciens enchantements trolls avec les bons composants.$B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !
'),
(8186,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8187,'Zanza peut créer les anciens enchantements trolls avec les bons composants.$B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !
'),
(8188,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8189,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8190,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8191,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8192,'Zanza peut créer les anciens enchantements trolls avec les bons composants. $B$BLe premier est une idole hakkari primordiale, qu''il faut prendre sur les plus puissants lieutenants de Hakkar : Jin''do et le seigneur sanglant.$B$BLe second est une poupée vaudou percée. On en trouve dans les tas de détritus qui jonchent cet endroit infâme. Fouillez les tas de hoodoo maudits.$B$BApportez-moi ces choses et je créerai pour vous un puissant enchantement !'),
(8193,'Aujourd''hui, entre 14 h et 16 h, nous organisons un concours pour désigner le plus grand pêcheur de tous ! Il suffit d''être la PREMIÈRE PERSONNE à m''apporter 40 poissons savoureux pêchés dans les bancs de poissons savoureux le long de la côte de Strangleronce, avant tout le monde, et vous serez $gproclamé:proclamée; $gmaître pêcheur:maîtresse pêcheuse; ! $B$B Si vous n''êtes pas la première personne à m''apporter 40 poissons, mon apprentie ici présente vous récompensera quand même en argent pour chaque lot de 5 poissons savoureux que vous lui apporterez.$B$B Oh, et ne traînez pas, les poissons savoureux s''abîment vite !
'),
(8194,'Même si nous avons déjà un gagnant, je vous achèterai quand même vos poissons savoureux à un prix raisonnable. Qu''en dites-vous ?'),
(8195,'Je cherche les Parangons de puissance qu''on appelle les pièces des tribus. C''est la monnaie qu''utilisent les divers habitants de Zul''Gurub, et chacune est imprégnée d''un mojo subtil mais puissant.$B$BIl en existe neuf sortes différentes. Certaines sont recherchées par mes compatriotes pour les diverses armures qu''ils offrent aux héros des Zandalar. Si vous en avez en trop, je vous échangerai un de nos jetons d''honneur contre un lot de trois. Vous pourrez utiliser ces jetons auprès de Rin''wosho le marchand ; il propose à nos héros des objets spéciaux en échange.'),
(8196,'La très puissante mangue d''essence pousse sur bon nombre d''îles des mers du Sud. Une seule mangue revigore ceux qui la mangent, aussi bien physiquement que mentalement. Si vous n''en avez jamais mangé, vous vous privez de quelque chose !$B$BNous en avons assez ici sur l''île pour vous en offrir une poignée en échange d''un jeton d''honneur Zandalar. Parlez à Vinchaxa si vous devez apprendre comment obtenir des jetons ; sinon, passons aux affaires !'),
(8221,'*Vrrr* *Clic*$B$B  Je cherche des poissons rares pour que le maître pêcheur Bluegill les répertorie. Si vous m''apportez un poisson-ange de Keefer, je vous offrirai cette belle récompense. $B$B *Bzzzt* *Vrrr*'),
(8222,'Depuis le temps que je travaille à la foire, j''ai appris pas mal de choses sur les clients. Voici l''une de ces pépites de sagesse : les clients adorent ce qui brille ! Peu importe ce que c''est : vous pourriez prendre un pied de chaise cassé et le faire briller, tous les enfants viendraient de loin pour en avoir un !$B$BAlors, $n, il me faut du sang de scorpide luminescent. Vous en trouverez sur les scorpides de Silithus, des Terres foudroyées ou des Steppes ardentes.'),
(8223,'Ce sang de scorpide marche du tonnerre, $n ! C''est fou comme un peu d''éclat et de brillance peut transformer un vulgaire bout de camelote en babiole convoitée. Les clients adorent ça, et c''est bien l''amour qui compte, vous ne trouvez pas...$B$BVous m''avez beaucoup aidé, $n, et même si je n''ai plus vraiment besoin de sang de scorpide luminescent, si vous m''en apportez encore, je vous l''échangerai quand même contre des tickets.'),
(8224,'*Vrrr* *Clic*$B$B  Je cherche des poissons rares pour que le maître pêcheur Bluegill les répertorie. Si vous m''apportez un poisson-reine dézien, je vous offrirai cette belle récompense. $B$B *Bzzzt* *Vrrr*'),
(8225,'*Vrrr* *Clic*$B$B  Je cherche des poissons rares pour que le maître pêcheur Bluegill les répertorie. Si vous m''apportez un coureur rayé bleu de Brownell, je vous offrirai cette belle récompense. $B$B *Bzzzt* *Vrrr*'),
(8238,'Je cherche les Parangons de puissance qu''on appelle les pièces des tribus. C''est la monnaie qu''utilisent les divers habitants de Zul''Gurub, et chacune est imprégnée d''un mojo subtil mais puissant.$B$BIl en existe neuf sortes différentes. Certaines sont recherchées par mes compatriotes pour les diverses armures qu''ils offrent aux héros des Zandalar. Si vous en avez en trop, je vous échangerai un de nos jetons d''honneur contre un lot de trois. Vous pourrez utiliser ces jetons auprès de Rin''wosho le marchand ; il propose à nos héros des objets spéciaux en échange.'),
(8239,'Je cherche les Parangons de puissance qu''on appelle les pièces des tribus. C''est la monnaie qu''utilisent les divers habitants de Zul''Gurub, et chacune est imprégnée d''un mojo subtil mais puissant.$B$BIl en existe neuf sortes différentes. Certaines sont recherchées par mes compatriotes pour les diverses armures qu''ils offrent aux héros des Zandalar. Si vous en avez en trop, je vous échangerai un de nos jetons d''honneur contre un lot de trois. Vous pourrez utiliser ces jetons auprès de Rin''wosho le marchand ; il propose à nos héros des objets spéciaux en échange.'),
(8241,'Ne gaspillons pas mon précieux temps en bavardages, $r. Il est temps de nous concentrer sur la reconstitution de notre réserve de fondant ardent, qui s''amenuise.$B$BVoici ce qu''il me faut de votre part :$B$B* Des écailles d''incendosaure.$B$B* Des barres de fer.$B$B* Du charbon.$B$BJe prendrai tout ce que vous pourrez m''offrir !$B$BEt vous avez intérêt à faire vite si vous voulez vous faire bien voir de la Confrérie.'),
(8242,'Ne gaspillons pas mon précieux temps en bavardages, $r. Il est temps de nous concentrer sur la reconstitution de notre réserve de fondant ardent, qui s''amenuise.$B$BVoici ce qu''il me faut de votre part :$B$B* Des écailles d''incendosaure.$B$B* Du cuir lourd.$B$B* Du charbon.$B$BJe prendrai tout ce que vous pourrez m''offrir !$B$BEt vous avez intérêt à faire vite si vous voulez vous faire bien voir de la Confrérie.
'),
(8243,'Avec votre nouveau rang au sein de la tribu, vous avez accès à quelques-uns de nos breuvages les plus puissants. Voyez... ces breuvages sont riches en mojo, bénis par Zanza et dignes d''aventuriers de tous horizons !$B$BJe vous laisse en choisir un parmi les trois que je propose ; en échange, j''exige un jeton d''honneur Zandalar. Notez que les effets d''un seul d''entre eux peuvent parcourir votre esprit à la fois.$B$BDites-moi quand vous serez $gprêt:prête; à marchander !'),
(8246,'$n, pour quelqu''un d''aussi $gexalté:exaltée; que vous chez les Zandalar, j''ai quelque chose de très spécial. Tout droit de notre patrie des mers du Sud... les sceaux des Zandalar ! Ces sceaux servent à améliorer n''importe quelle pièce d''épaules que vous possédez. Que vous cherchiez la puissance, le mojo ou la sérénité, j''ai ce qu''il vous faut !$b$bJe demande quinze jetons d''honneur Zandalar en échange du sceau de votre choix. Si vous avez les jetons, je suis prêt à conclure l''affaire !'),
(8249,'Mes voleurs doivent perfectionner leur crochetage, et il me faut des serrures assez difficiles ; ce que Zan nous fabrique ne convient qu''aux néophytes les plus débutants.$b$bJe vous propose un marché : si vous m''apportez 5 boîtes de camelote lourdes, je vous fournirai quelques-uns des meilleurs couteaux de lancer que les voleurs aient jamais connus.$b$bVous pouvez ouvrir les boîtes et les fouiller, mais il faudra y laisser au moins quelques pièces... même un voleur en formation a besoin de motivation.'),
(8266,'Je comprends qu''il soit parfois difficile de l''emporter au goulet des Chanteguerre. Pourtant, vos efforts en notre faveur, même sans victoire, comptent.$B$BSi vous accomplissez une des épreuves du goulet des Chanteguerre sans remporter la victoire, vous recevrez tout de même un ruban du sacrifice. Apportez-le-moi pour que les Sentinelles puissent vous récompenser d''avoir agi en notre nom... même si vous n''avez pas pu gagner cette fois.'),
(8268,'Je comprends qu''il soit parfois difficile de l''emporter au goulet des Chanteguerre. Pourtant, vos efforts en notre faveur, même sans victoire, comptent.$B$BSi vous accomplissez une des épreuves du goulet des Chanteguerre sans remporter la victoire, vous recevrez tout de même un ruban du sacrifice. Apportez-le-moi pour que les Voltigeurs puissent vous récompenser d''avoir agi en notre nom... même si vous n''avez pas pu gagner cette fois.'),
(8291,'Avez-vous combattu au goulet des Chanteguerre et défendu le fort d''Aile-argent ?'),
(8292,'Votre dernière tâche a été prise en compte. Apportez-moi d''autres marques d''honneur et vous serez $grécompensé:récompensée;.'),
(8293,'Votre dernière tâche a été prise en compte. Apportez-moi d''autres marques d''honneur et vous serez $grécompensé:récompensée;.'),
(8294,'Le sang de nos ennemis est une marque d''honneur. Portez-vous une telle marque ?'),
(8297,'Vous avez les marques d''honneur, $n ? La Ligue d''Arathor ne peut pas livrer une bataille digne de ce nom sans elles...'),
(8298,'$n, la Ligue d''Arathor vous confie une mission permanente : retourner au bassin Arathi, vous procurer d''autres marques d''honneur et me les rapporter.'),
(8299,'Qu''y a-t-il, $R ? Vous avez les marques d''honneur ? Retournez au bassin Arathi, tuez la vermine de l''Alliance et emparez-vous de ses ressources pour la Dame noire !'),
(8300,'$n, les Profanateurs vous confient une mission permanente : retourner au bassin Arathi, vous procurer d''autres marques d''honneur et me les rapporter.'),
(8319,'Continuez à m''apporter des textes. Nous chasserons bientôt le Marteau du crépuscule de Silithus.'),
(8320,'Partez dans le désert et trouvez les géoseigneurs du crépuscule, $n. Revenez me voir quand ils seront morts.'),
(8324,'Vous avez trouvé d''autres textes chiffrés ? Apportez-m''en une bonne pile ; ce travail de déchiffrement prend du temps.'),
(8333,'S''il vous faut un autre médaillon de rang de cultiste du crépuscule, je me ferai un plaisir de vous rendre service. Il me faudra cependant un autre éclat brillant et quelques blasons abyssaux...'),
(8342,'$n, si vous comptez vous attaquer de nouveau au Haut conseil abyssal, il vous faudra un autre anneau de seigneurie du crépuscule. Apportez-moi d''autres éclats et d''autres sceaux et je vous en fabriquerai un.'),
(8362,'Vous avez prouvé que vous savez vous débrouiller au combat, $n. Continuons de mettre la pression sur le Marteau du crépuscule. Allez combattre d''autres templiers abyssaux, je vous récompenserai avec quelques-unes des choses que Huum et moi avons trouvées au combat.'),
(8363,'Vous avez montré que vous êtes largement $gcapable:capable; d''affronter un duc abyssal, $n. J''encourage toujours les bonnes habitudes. Apportez-moi d''autres sceaux et je vous donnerai une récompense.'),
(8364,'Vous avez vraiment dépassé toutes mes attentes, $n. Vous vous attaquez à des adversaires que Huum et moi réfléchirions longuement avant d''affronter.$B$BÀ ce stade, le mieux que je puisse faire, c''est de continuer à récompenser vos efforts dans la lutte contre le Marteau du crépuscule et ses seigneurs.$B$BApportez-moi d''autres sceptres abyssaux et je ferai de mon mieux pour vous donner une récompense digne de ce nom.'),
(8383,'La bataille fait rage dans la vallée d''Alterac, $n ! Avez-vous fait votre part ces derniers temps, $n ?'),
(8384,'La guerre contre la Horde épuise rapidement nos réserves, $n. Il est vital de garder le contrôle du bassin Arathi pour que les ressources continuent d''affluer ! Avez-vous déjà prêté main-forte en Arathi ?'),
(8385,'Ah, $n. J''espère que vous continuerez à mettre votre expérience au service des différents fronts. Beaucoup de nos gars et de nos filles sur le terrain admirent les vétérans aguerris comme vous.'),
(8386,'N''oubliez pas que la lutte pour le goulet des Chanteguerre ne consiste pas seulement à protéger des arbres. Il s''agit de maintenir une barrière naturelle entre Orneval et les Tarides. Vous apportez des nouvelles du champ de bataille, $n ?'),
(8387,'La bataille pour l''Alterac fait rage ! Vous devez retourner dans la vallée d''Alterac et chasser une fois de plus les envahisseurs du territoire Loup-de-givre, $n !'),
(8388,'Bien des combattants courageux vous admirent, $n. Vous restez un exemple pour tous dans la lutte contre l''Alliance. Quelles nouvelles rapportez-vous de vos voyages ?'),
(8389,'La bataille fait rage au goulet des Chanteguerre, $n. Faites votre part pour chasser les Sentinelles d''Aile-argent de nos terres !'),
(8390,'La guerre contre la racaille de l''Alliance exige des ressources, $n ! Nous ne pouvons pas laisser nos réserves s''épuiser en pleine bataille. Continuez à faire en sorte que le bassin Arathi reste entre nos mains ! '),
(8391,'La guerre contre la Horde épuise rapidement nos réserves, $n. Il est vital de garder le contrôle du bassin Arathi pour que les ressources continuent d''affluer ! Avez-vous déjà prêté main-forte en Arathi ?'),
(8392,'La guerre contre la Horde épuise rapidement nos réserves, $n. Il est vital de garder le contrôle du bassin Arathi pour que les ressources continuent d''affluer ! Avez-vous déjà prêté main-forte en Arathi ?'),
(8397,'La guerre contre la Horde épuise rapidement nos réserves, $n. Il est vital de garder le contrôle du bassin Arathi pour que les ressources continuent d''affluer ! Avez-vous déjà prêté main-forte en Arathi ?'),
(8398,'La guerre contre la Horde épuise rapidement nos réserves, $n. Il est vital de garder le contrôle du bassin Arathi pour que les ressources continuent d''affluer ! Avez-vous déjà prêté main-forte en Arathi ?'),
(8404,'N''oubliez pas que la lutte pour le goulet des Chanteguerre ne consiste pas seulement à protéger des arbres. Il s''agit de maintenir une barrière naturelle entre Orneval et les Tarides. Vous apportez des nouvelles du champ de bataille, $n ?  '),
(8405,'N''oubliez pas que la lutte pour le goulet des Chanteguerre ne consiste pas seulement à protéger des arbres. Il s''agit de maintenir une barrière naturelle entre Orneval et les Tarides. Vous apportez des nouvelles du champ de bataille, $n ? '),
(8406,'N''oubliez pas que la lutte pour le goulet des Chanteguerre ne consiste pas seulement à protéger des arbres. Il s''agit de maintenir une barrière naturelle entre Orneval et les Tarides. Vous apportez des nouvelles du champ de bataille, $n ?'),
(8407,'N''oubliez pas que la lutte pour le goulet des Chanteguerre ne consiste pas seulement à protéger des arbres. Il s''agit de maintenir une barrière naturelle entre Orneval et les Tarides. Vous apportez des nouvelles du champ de bataille, $n ?'),
(8408,'N''oubliez pas que la lutte pour le goulet des Chanteguerre ne consiste pas seulement à protéger des arbres. Il s''agit de maintenir une barrière naturelle entre Orneval et les Tarides. Vous apportez des nouvelles du champ de bataille, $n ?'),
(8417,'Stoley a craché ma gnôle ?'),
(8431,'La bataille fait rage au goulet des Chanteguerre, $n. Faites votre part pour chasser les Sentinelles d''Aile-argent de nos terres !'),
(8432,'La bataille fait rage au goulet des Chanteguerre, $n. Faites votre part pour chasser les Sentinelles d''Aile-argent de nos terres !'),
(8433,'La bataille fait rage au goulet des Chanteguerre, $n. Faites votre part pour chasser les Sentinelles d''Aile-argent de nos terres !'),
(8434,'La bataille fait rage au goulet des Chanteguerre, $n. Faites votre part pour chasser les Sentinelles d''Aile-argent de nos terres !'),
(8435,'La bataille fait rage au goulet des Chanteguerre, $n. Faites votre part pour chasser les Sentinelles d''Aile-argent de nos terres !'),
(8440,'La guerre contre la racaille de l''Alliance exige des ressources, $n ! Nous ne pouvons pas laisser nos réserves s''épuiser en pleine bataille. Continuez à faire en sorte que le bassin Arathi reste entre nos mains ! '),
(8441,'La guerre contre la racaille de l''Alliance exige des ressources, $n ! Nous ne pouvons pas laisser nos réserves s''épuiser en pleine bataille. Continuez à faire en sorte que le bassin Arathi reste entre nos mains !'),
(8442,'La guerre contre la racaille de l''Alliance exige des ressources, $n ! Nous ne pouvons pas laisser nos réserves s''épuiser en pleine bataille. Continuez à faire en sorte que le bassin Arathi reste entre nos mains !'),
(8443,'La guerre contre la racaille de l''Alliance exige des ressources, $n ! Nous ne pouvons pas laisser nos réserves s''épuiser en pleine bataille. Continuez à faire en sorte que le bassin Arathi reste entre nos mains !'),
(8466,'Vous avez fait vos preuves auprès de moi, mais vous devrez peut-être continuer à les faire auprès des frères méfiants de ma tribu. Dans ce but, je peux peut-être continuer à vous aider.$B$BCertains furbolgs Mort-bois portent une coiffe caractéristique qui peut servir de preuve que vous réduisez leur nombre. Apportez-moi une plume de chaque coiffe que vous récupérerez ; pour chaque lot de cinq que vous m''apporterez, vous gagnerez de la reconnaissance auprès des Grumegueules.'),
(8467,'Vous avez fait vos preuves auprès de moi, mais vous devrez peut-être continuer à les faire auprès des frères méfiants de ma tribu. Dans ce but, je peux peut-être continuer à vous aider.$B$BCertains furbolgs Mort-bois portent une coiffe caractéristique qui peut servir de preuve que vous réduisez leur nombre. Apportez-moi une plume de chaque coiffe que vous récupérerez ; pour chaque lot de cinq que vous m''apporterez, vous gagnerez de la reconnaissance auprès des Grumegueules.'),
(8469,'Vous avez assurément gagné ma confiance, $n, mais vous devrez peut-être continuer à gagner celle de ma tribu, qui se méfie de tout. Il y a une chose que vous pouvez faire pour gagner cette confiance.$B$BLes Tombe-hiver portent, dit-on, des perles spirituelles pour se protéger des esprits impurs. Ces perles ont clairement échoué, puisque les Tombe-hiver sont eux-mêmes les agents de la corruption. Apportez-moi ces perles spirituelles prises sur les furbolgs Tombe-hiver tombés ; pour chaque lot de cinq que vous m''apporterez, vous gagnerez de la reconnaissance auprès des Grumegueules.'),
(8508,'Je suppose que vous voulez faire signer ces papiers, $Gmon gars:ma petite; ?'),
(8546,'Ouais, j''suis content que t''es là, man. Tu m''as déjà aidé, et maintenant j''ai encore besoin de toi. On cherche toujours à rassembler plus de barres de mithril pour l''effort de guerre ; on va fabriquer plein d''armures, d''armes et de trucs pour aller écrabouiller ces insectes à Ahn''Qiraj.$B$BAlors si t''es un vrai ami, tu me rapportes d''autres piles de barres de mithril. Je prends tout ce que t''as jusqu''à ce qu''on atteigne notre quota. T''en as pour moi, là ?'),
(8550,'Rebonjour, $n. Je suis heureuse que vous souhaitiez me reparler de notre besoin sans fin de pacifique. L''effort de guerre continue, et avec lui notre production de potions et d''élixirs pour soutenir les batailles à venir. Voulez-vous encore nous aider, $C ? Il me faut la même quantité de pacifique que la dernière fois ; si vous pouvez en cueillir et me la rapporter ici, je vous en serais très reconnaissante. Bien sûr, si vous l''avez déjà sur vous, je l''accepterai avec grand plaisir dès maintenant'),
(8579,'Nous sentons la présence de nos frères asservis au plus profond d''Ahn''Qiraj ; pourtant, même une armée de dragons ne suffirait pas à les délivrer, $r.$B$BLe sort qui les a emprisonnés nous placerait fermement sous le contrôle de C''Thun si nous nous approchions davantage de lui.$B$BLe dieu très ancien a prévu notre venue. Tout espoir est perdu. Quelle différence pourrait bien faire un simple mortel comme vous ?'),
(8581,'Pele''keiki savoir toi venir aider. Apporte beaucoup fleurs de feu et rends lui très content. Pele''keiki peut-être faire grosses bombes avec fleurs de feu. Les lâcher sur insectes depuis sa chauve-souris au-dessus d''Ahn''Qiraj quand guerre venir. Mais Pele''keiki besoin plus de fleurs de feu, $c !$B$BToi apporter fleurs de feu à Pele''keiki, vite vite. Reviens avec au moins autant que la dernière fois, et Pele''keiki être content.'),
(8583,'En fait, il semble bien que nous ayons besoin d''encore plus de lotus pourpre, $c. Mes propres études n''ont pas encore trouvé de nouvelle utilisation à cette plante, mais il reste des méthodes éprouvées à employer.$B$BJ''ai besoin que vous retourniez sur le terrain récolter au moins vingt échantillons de lotus pourpre. Rapportez-les-moi ici.'),
(8589,'C''est vrai, $c, il me faut encore du cuir lourd. Les demandes des généraux et de leurs intendants semblent sans fin. Et ce n''est rien comparé à ce que réclament les maîtres de zeppelin !$B$BJe dois réunir mon quota en vitesse. $n, apportez-moi d''autres piles de cuir lourd dès que possible !'),
(8591,'$C, comme vous le voyez, je dois encore rassembler du cuir épais. Une fois de plus, je vous demande votre aide pour cette tâche, et je vous promets que si vous l''accomplissez, vos efforts seront reconnus.$B$BLe temps presse ! Revenez avec le cuir épais pour que nous puissions finir nos préparatifs et partir en guerre, $ghéros:héroïne; !'),
(8595,'Tuer un seigneur qiraji est un exploit remarquable pour un mortel, $n. Mais ils sont nombreux et puissants. Continuez à les vaincre pour prouver votre valeur en tant que $gnotre champion:notre championne;.'),
(8601,'Les préparatifs de la guerre imminente à Ahn''Qiraj avancent, $c. Mais pour être sûr que nous ne prenions pas de retard, ou du moins que ce ne soit pas moi qui nous en fasse prendre, je veux que vous rapportiez une autre pile de cuir robuste. Votre diligence en la matière sera très appréciée, $n.'),
(8605,'Content de vous revoir, $C. Nous poursuivons ici les préparatifs pour l''effort de guerre, et toute l''aide que vous pourrez m''apporter pour rassembler des bandages en laine sera la bienvenue. La moindre assistance sera très appréciée. J''espère seulement que nos efforts suffiront. J''ai perdu trop d''âmes nobles sur les champs de bataille d''hier pour ne pas faire tout ce qui est en mon pouvoir afin que cela ne se reproduise pas.'),
(8608,'Vous êtes $grevenu:revenue; ? Intéressant. Comme vous le voyez, je continue de collecter pour « l''effort de guerre » d''Ahn''Qiraj. Ce qui veut dire que j''ai besoin que vous alliez de nouveau me chercher une pile de bandages en tisse-mage. J''attends votre retour, $c.'),
(8610,'Le moment approche où nous nous lancerons tête baissée dans le brasier d''Ahn''Qiraj, $gprêtre:prêtresse;. Mais d''abord, nous devons rassembler nos forces et nous préparer pour survivre à l''assaut des insectes et de leurs maîtres.$B$BSi vous êtes de nouveau ici, c''est sûrement que vous souhaitez faire un nouveau don de bandages en étoffe runique à l''effort de guerre ? Faites-le dès que possible et revenez me voir.'),
(8612,'Comme vous le voyez, $c, il nous faut encore mettre de côté de la nourriture pour les soldats. Je ne sais pas si vous avez déjà fait la guerre, mais une fois passé le choc du champ de bataille, on a vite faim. Vous avez fait du bon travail la dernière fois, alors je compte sur vous pour faire aussi bien, voire un peu plus vite, en m''apportant une autre pile de ces steaks de loup maigre.'),
(8614,'Comme tu vois, on a encore besoin de plein de poissons. Les combattants de la guerre d''Ahn''Qiraj qui arrive vont avoir besoin de beaucoup manger, alors il me faut toute la queue-jaune tachetée que je peux trouver. Tu les pêches, tu les cuisines et tu me les rapportes ici, et t''auras mes remerciements, et ceux de la Horde.'),
(8616,'Le dernier lot de saumon cuit au four que vous avez donné à l''effort de guerre avait l''air délicieux, $C. J''avoue que j''ai été tenté d''en garder quelques-uns pour moi. Comme vous le voyez, nous n''avons pas encore atteint notre quota ici. J''espère que si vous êtes $grevenu:revenue;, c''est que vous avez une autre pile de saumon cuit au four sur vous'),
(8732,'Je suppose que vous voulez faire signer ces papiers, $Gmon garçon:ma fille; ?'),
(8742,'Mille ans ont passé et, comme le voulait le destin, quelqu''un se tient devant moi. Quelqu''un qui mènera son peuple vers une ère nouvelle.$B$BLe dieu très ancien tremble, $n. Oh oui, il craint votre foi. Brisez la prophétie de C''Thun.$B$BIl sait que vous venez, $gchampion:championne;, et qu''avec vous vient la puissance de Kalimdor. Vous n''avez qu''à me prévenir quand vous serez $gprêt:prête; et je vous remettrai le Sceptre des Sables changeants.'),
(8748,'Votre défense continue des enfants de Kalimdor a été reconnue. Donnez-moi votre chevalière pour que je puisse en renforcer les pouvoirs.'),
(8749,'Vous honorez les miens, $n. Abattez les ennemis de Kalimdor ! Montrez-leur ce qu''il en coûte de profaner la terre de la lumière éternelle des étoiles.$b$bVous avez mérité une nouvelle amélioration. Donnez-moi votre chevalière pour que je puisse en accroître la puissance.'),
(8750,'Un dévouement d''une telle ampleur est rare. Vous avez montré que votre volonté est inébranlable, $n. Vous serez grandement $grécompensé:récompensée; pour votre vigilance sans faille sur notre monde.$b$bDonnez-moi votre chevalière pour que je puisse en renforcer l''enchantement.'),
(8751,'Jamais je n''ai vu une telle ténacité ! Le Vol de bronze vous accorde un dernier enchantement. L''Intemporel en personne l''a demandé !$b$bDonnez-moi votre chevalière pour que je puisse faire les ajustements nécessaires.'),
(8753,'Votre défense continue des enfants de Kalimdor a été reconnue. Donnez-moi votre chevalière pour que je puisse en renforcer les pouvoirs.'),
(8754,'Vous honorez les miens, $n. Abattez les ennemis de Kalimdor ! Montrez-leur ce qu''il en coûte de profaner la terre de la lumière éternelle des étoiles.$b$bVous avez mérité une nouvelle amélioration. Donnez-moi votre chevalière pour que je puisse en accroître la puissance.'),
(8755,'Un dévouement d''une telle ampleur est rare. Vous avez montré que votre volonté est inébranlable, $n. Vous serez grandement $grécompensé:récompensée; pour votre vigilance sans faille sur notre monde.$b$bDonnez-moi votre chevalière pour que je puisse en renforcer l''enchantement.'),
(8756,'Jamais je n''ai vu une telle ténacité ! Le Vol de bronze vous accorde un dernier enchantement. L''Intemporel en personne l''a demandé !$b$bDonnez-moi votre chevalière pour que je puisse faire les ajustements nécessaires.'),
(8758,'Votre défense continue des enfants de Kalimdor a été reconnue. Donnez-moi votre chevalière pour que je puisse en renforcer les pouvoirs.'),
(8759,'Vous honorez les miens, $n. Abattez les ennemis de Kalimdor ! Montrez-leur ce qu''il en coûte de profaner la terre de la lumière éternelle des étoiles.$b$bVous avez mérité une nouvelle amélioration. Donnez-moi votre chevalière pour que je puisse en accroître la puissance.'),
(8760,'Un dévouement d''une telle ampleur est rare. Vous avez montré que votre volonté est inébranlable, $n. Vous serez grandement $grécompensé:récompensée; pour votre vigilance sans faille sur notre monde.$b$bDonnez-moi votre chevalière pour que je puisse en renforcer l''enchantement.'),
(8761,'Jamais je n''ai vu une telle ténacité ! Le Vol de bronze vous accorde un dernier enchantement. L''Intemporel en personne l''a demandé !$b$bDonnez-moi votre chevalière pour que je puisse faire les ajustements nécessaires.'),
(8764,'$gChampion:Championne;, si vous décidez de suivre une autre voie, présentez-moi votre chevalière et une montagne de scarabées pris à nos ennemis d''Ahn''Qiraj.'),
(8765,'$gChampion:Championne;, si vous décidez de suivre une autre voie, présentez-moi votre chevalière et une montagne de scarabées pris à nos ennemis d''Ahn''Qiraj.'),
(8766,'$gChampion:Championne;, si vous décidez de suivre une autre voie, présentez-moi votre chevalière et une montagne de scarabées pris à nos ennemis d''Ahn''Qiraj.'),
(8811,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Hurlevent.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8812,'Pour les aventuriers qui n''ont qu''un seul sceau de recommandation, je l''échangerai contre un peu de reconnaissance auprès des Exilés de Gnomeregan.$B$BGardez cependant à l''esprit qu''il vaut mieux remettre une pile de dix sceaux d''un coup : vos efforts en seront davantage reconnus. Nous proposons l''échange d''un seul sceau pour rendre service à ceux qui n''en ont pas assez pour une pile complète de dix.$B$BCela dit, je suis à votre disposition si vous souhaitez tout de même remettre un seul sceau.'),
(8813,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Darnassus.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8814,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part des exilés de Gnomeregan.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8815,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Orgrimmar.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8816,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Fossoyeuse.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8817,'Pour les aventuriers qui n''ont qu''un seul sceau de recommandation, je l''échangerai contre un peu de reconnaissance auprès de Fossoyeuse.$B$BGardez cependant à l''esprit qu''il vaut mieux remettre une pile de dix sceaux d''un coup : vos efforts en seront davantage reconnus. Nous proposons l''échange d''un seul sceau pour rendre service à ceux qui n''en ont pas assez pour une pile complète de dix.$B$BCela dit, je suis à votre disposition si vous souhaitez tout de même remettre un seul sceau.'),
(8818,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de la tribu Sombrelance.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8819,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Hurlevent.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8820,'J''accepte les sceaux de recommandation des aventuriers qui les ont reçus dans l''exercice de leurs fonctions. Pour chaque lot de dix que vous me remettrez, je veillerai à ce que vos actes soient dûment reconnus auprès des Exilés de Gnomeregan. J''accepte aussi les sceaux isolés, mais avec une reconnaissance bien moindre. Nous nous intéressons bien davantage aux plus grands faits d''armes, même si aucun exploit ne sera ignoré.$B$BCela dit, je prendrai volontiers vos sceaux si vous êtes $gprêt:prête; à en remettre un lot.'),
(8821,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Darnassus.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8822,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus des exilés de Gnomeregan.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8823,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Orgrimmar.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8824,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Fossoyeuse.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8825,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus des Pitons du Tonnerre.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8826,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de la tribu Sombrelance.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8830,'Pour les aventuriers qui n''ont qu''un seul sceau de recommandation, je l''échangerai contre un peu de reconnaissance auprès de Darnassus.$B$BGardez cependant à l''esprit qu''il vaut mieux remettre une pile de dix sceaux d''un coup : vos efforts en seront davantage reconnus. Nous proposons l''échange d''un seul sceau pour rendre service à ceux qui n''en ont pas assez pour une pile complète de dix.$B$BCela dit, je suis à votre disposition si vous souhaitez tout de même remettre un seul sceau.'),
(8831,'J''accepte les sceaux de recommandation des aventuriers qui les ont reçus dans l''exercice de leurs fonctions. Pour chaque lot de dix que vous me remettrez, je veillerai à ce que vos actes soient dûment reconnus auprès de Darnassus. J''accepte aussi les sceaux isolés, mais avec une reconnaissance bien moindre. Nous nous intéressons bien davantage aux plus grands faits d''armes, même si aucun exploit ne sera ignoré.$B$BCela dit, je prendrai volontiers vos sceaux si vous êtes $gprêt:prête; à en remettre un lot.'),
(8832,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Fossoyeuse.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8833,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Fossoyeuse.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8834,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Forgefer.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8835,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Forgefer.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8836,'Pour les aventuriers qui n''ont qu''un seul sceau de recommandation, je l''échangerai contre un peu de reconnaissance auprès de Hurlevent.$B$BGardez cependant à l''esprit qu''il vaut mieux remettre une pile de dix sceaux d''un coup : vos efforts en seront davantage reconnus. Nous proposons l''échange d''un seul sceau pour rendre service à ceux qui n''en ont pas assez pour une pile complète de dix.$B$BCela dit, je suis à votre disposition si vous souhaitez tout de même remettre un seul sceau.'),
(8837,'J''accepte les sceaux de recommandation des aventuriers qui les ont reçus dans l''exercice de leurs fonctions. Pour chaque lot de dix que vous me remettrez, je veillerai à ce que vos actes soient dûment reconnus auprès de Hurlevent. J''accepte aussi les sceaux isolés, mais avec une reconnaissance bien moindre. Nous nous intéressons bien davantage aux plus grands faits d''armes, même si aucun exploit ne sera ignoré.$B$BCela dit, je prendrai volontiers vos sceaux si vous êtes $gprêt:prête; à en remettre un lot.'),
(8838,'Pour les aventuriers qui n''ont qu''un seul sceau de recommandation, je l''échangerai contre un peu de reconnaissance auprès des Exilés de Gnomeregan.$B$BGardez cependant à l''esprit qu''il vaut mieux remettre une pile de dix sceaux d''un coup : vos efforts en seront davantage reconnus. Nous proposons l''échange d''un seul sceau pour rendre service à ceux qui n''en ont pas assez pour une pile complète de dix.$B$BCela dit, je suis à votre disposition si vous souhaitez tout de même remettre un seul sceau.'),
(8839,'J''accepte les sceaux de recommandation des aventuriers qui les ont reçus dans l''exercice de leurs fonctions. Pour chaque lot de dix que vous me remettrez, je veillerai à ce que vos actes soient dûment reconnus auprès des Exilés de Gnomeregan. J''accepte aussi les sceaux isolés, mais avec une reconnaissance bien moindre. Nous nous intéressons bien davantage aux plus grands faits d''armes, même si aucun exploit ne sera ignoré.$B$BCela dit, je prendrai volontiers vos sceaux si vous êtes $gprêt:prête; à en remettre un lot.'),
(8840,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de Orgrimmar.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8841,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de Orgrimmar.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8842,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part des Pitons du Tonnerre.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8843,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus des Pitons du Tonnerre.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8844,'Les aventuriers qui n''ont qu''une seule chevalière de mérite ne recevront qu''une reconnaissance minime de la part de la tribu Sombrelance.$b$bN''oubliez pas qu''il est préférable de remettre une série de dix chevalières à la fois. Si vous procédez ainsi, vos efforts seront mieux reconnus. Nous proposons cet échange comme un service pour ceux qui n''ont pas une pile de dix.$b$bCeci posé, je suis en mesute de vous aider si vous souhaitez me remettre une seule chevalière.'),
(8845,'Je ramasse les chevalières de mérite que les aventuriers reçoivent lorsqu''ils font leur devoir. Pour chaque série de dix chevalières que vous me remettez, je veille à ce que vos exploits soient connus de la tribu Sombrelance.J''accepte aussi les chevalières à l''unité, mais c''est beaucoup moins rentable.Nous n''ignorons aucun exploit, mais les plus impressionnants sont mieux écoutés.$b$bCeci dit, je prendrai volontiers vos chevalières, si vous êtes prêt à m''en remettre une série.'),
(8846,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8847,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8848,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8849,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8850,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8851,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8852,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8853,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8854,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8855,'Ah, vous venez chercher des fournitures supplémentaires pour vous-même, c''est ça ? Je comprends parfaitement le besoin de matériel supplémentaire... il suffit de regarder autour de vous si vous voulez une preuve.$B$BJe vais vous délivrer des fournitures supplémentaires, mais vous devrez me donner en échange un nombre approprié de sceaux de recommandation. Vous ne recevrez aucune reconnaissance en cédant vos sceaux de cette manière, mais vous trouverez peut-être quelque chose d''utile pour rester en vie quand la bataille sera enfin là.'),
(8862,'La chandelle d''Élune est un artefact très vénéré par les disciples de la fête lunaire. Elle renferme une véritable lumière de lune, prête à être libérée !$B$BCette lumière est inoffensive pour la plupart des créatures, mais vous verrez qu''Omen et ses serviteurs en sont brûlés et éblouis.'),
(8863,'Si vous avez faim, vous êtes au bon endroit, mon ami !$B$BLes raviolis sont le plat traditionnel de la fête lunaire ; on les sert depuis la toute première fête lunaire, et je suis heureux de pouvoir en proposer pour celle-ci. Pour une seule pièce d''ancêtre, je vous ferai goûter l''un des plats les plus savoureux que vous mangerez jamais !'),
(8864,'J''ai une sélection de robes qui pourraient vous intéresser. Ces robes ont été portées autrefois pendant la fête lunaire, et la sélection que j''ai aujourd''hui est peut-être la plus belle que j''aie jamais vue. Chacune est faite à la main avec les composants les plus fins et les plus doux.$B$BEn échange de quelques pièces d''ancêtre, je vous laisserai choisir l''un des trois modèles que j''ai, pour le garder. Cela vous convient-il ?'),
(8865,'J''ai le plaisir de vous informer que j''ai une belle sélection d''ensembles pantalon de fête que vous pouvez acquérir... mais seulement en échange de pièces d''ancêtre. Si la mode compte pour vous, c''est exactement ce que vous cherchez ! Je vous assure que vous ne trouverez nulle part ailleurs des ensembles comme ceux-là.$B$BEn échange de quelques pièces d''ancêtre, je vous laisserai choisir l''un des trois modèles que j''ai, pour le garder. Cela vous convient-il ?'),
(8876,'Je détiens les secrets de fabrication des fusées de la fête lunaire, et je suis heureux de partager mon savoir avec les gens d''honneur.$B$BEn échange de pièces d''ancêtre, je peux vous offrir la recette pour fabriquer une petite fusée...'),
(8877,'Les fusées sont une merveilleuse façon de célébrer, mais pour les voir dans toute leur gloire... il faut les tirer avec un lanceur.$B$BApportez-moi des pièces d''ancêtre et je peux vous apprendre à fabriquer des lance-fusées comme ceux que vous voyez à Reflet-de-Lune.'),
(8878,'Les robes et les ensembles pantalon que vous voyez sont des vêtements traditionnels venus d''il y a bien des années. On les porte en l''honneur des anciennes traditions et des êtres chers disparus.$B$BSi vous m''apportez des pièces d''ancêtre, $n, je vous donnerai le patron pour confectionner des robes ou des ensembles rouges traditionnels.'),
(8879,'Les grandes fusées de fête illuminent le ciel avec éclat ; seules les fusées à bouquet rivalisent avec leur splendeur !$B$BApportez-moi des pièces d''ancêtre, $n, et je partagerai avec vous le secret de leur fabrication.'),
(8880,'Les fusées à bouquet sont un assemblage de fusées individuelles, et leur beauté est saisissante ! Apportez-moi des pièces d''ancêtre et je partagerai avec vous le secret de leur fabrication...'),
(8881,'Les grandes fusées à bouquet demandent beaucoup de ressources et de savoir-faire, mais leur éclat et leur beauté en valent la peine ! Apportez-moi des pièces d''ancêtre et je vous apprendrai à les fabriquer.'),
(8882,'Les plus beaux feux d''artifice doivent comporter des fusées à bouquet, et ces fusées doivent être tirées avec des lanceurs à bouquet ! N''est-il donc pas logique que vous appreniez les secrets de fabrication des lanceurs à bouquet ? Apportez-moi des pièces d''ancêtre et je vous transmettrai ce savoir.'),
(8893,'Le Super-Oeuf-O-Matic est la dernière invention de Curgle Cranklehop. C''est une machine assez impressionnante.$B$BLe Super-Oeuf-O-Matic crachote furieusement quand vous approchez du panneau de commande.'),
(8952,'Vous voilà de retour, $n. Il faut que vous me racontiez tout ce que vous avez découvert. Mais d''abord, occupons-nous de votre récompense.'),
(8955,'Vous voilà de retour, $n. Il faut que vous me racontiez tout ce que vous avez découvert. Mais d''abord, occupons-nous de votre récompense.'),
(8981,'Êtes-vous $gvenu:venue; apporter un cadeau d''amour et d''adoration à votre chef préféré ?'),
(8993,'Êtes-vous $gvenu:venue; apporter un cadeau d''amour et d''adoration à votre chef préféré ?'),
(9000,'Comme convenu, êtes-vous $gprêt:prête; à me remettre vos pièces de Traqueur de bêtes en échange de votre nouvelle coiffe et de votre nouvelle tunique de maître des bêtes ?'),
(9003,'Comme convenu, êtes-vous $gprêt:prête; à me remettre vos pièces de Dévot en échange de votre nouvelle couronne et de votre nouvelle robe vertueuses ?'),
(9008,'Comme convenu, êtes-vous $gprêt:prête; à me remettre vos pièces de Traqueur de bêtes en échange de votre nouvelle coiffe et de votre nouvelle tunique de maître des bêtes ?'),
(9012,'Comme convenu, êtes-vous $gprêt:prête; à me remettre vos pièces Brume-d''effroi en échange de votre nouveau masque et de votre nouvelle robe Brume-de-mort ?'),
(9014,'Comme convenu, êtes-vous $gprêt:prête; à me remettre vos pièces du magistère en échange de votre nouvelle couronne et de votre nouvelle robe de sorcier ?'),
(9018,'Vous voilà de retour et je vois dans vos yeux que vous avez beaucoup à me raconter, $n. Occupons-nous d''abord de votre récompense.'),
(9021,'Vous voilà de retour et je vois dans vos yeux que vous avez beaucoup à me raconter, $n. Occupons-nous d''abord de votre récompense.'),
(9033,'Le devoir, l''honneur, le dévouement... Que signifient ces mots pour vous ?'),
(9094,'Si vous m''apportez trente runes nécrotiques, je vous donnerai en retour la protection des mains de votre choix. Elles devraient vous être précieuses dans notre combat contre le Fléau mort-vivant.'),
(9123,'Nul n''est entré dans Naxxramas et n''en est revenu pour le raconter.'),
(9125,'Vous avez fait un travail exemplaire avec le premier ballot, $n. Si vous en avez d''autres, je les prends maintenant. Pour chaque ballot que vous me remettrez, je vous récompenserai avec un autre insigne.'),
(9127,'Dans mon métier, on n''a jamais trop de fragments d''os, $n. Chaque fois que vous en aurez en trop, apportez-les-moi et je vous récompenserai avec un autre insigne.'),
(9129,'À vrai dire, je me sers de ces noyaux pour fabriquer l''armure Givrefeu. C''est l''armure que portent les mages qui combattent à Naxxramas. Sans vous et les gens comme vous, nous serions sans aucun doute en train de perdre cette guerre.$b$bCela dit, apportez-moi d''autres noyaux et je vous accorderai d''autres insignes.'),
(9132,'Pour chaque brassée de débris, je vous donne un insigne ; plus il y en a, mieux c''est. Maintenant, disparaissez de ma vue avant que je vous coupe en deux !
'),
(9137,'Pour chaque botte de frondes que vous me livrerez, je vous paierai avec l''insigne de votre choix, de l''Aube ou de la Croisade.$B$BLes insignes peuvent être remis à l''intendant contre diverses récompenses.'),
(9142,'Vous connaissez la chanson, gamin. Un jeton de bravoure vous vaut une commission d''artisan.'),
(9165,'Nom, grade et matricule !'),
(9203,'Vous venez remplir un bon de commande, $C ?'),
(9221,'Choisissez bien. Ni repris ni échangé.'),
(9222,'Choisissez bien. Ni repris ni échangé.'),
(9223,'Choisissez bien. Ni repris ni échangé.'),
(9224,'Choisissez bien. Ni repris ni échangé.'),
(9237,'Vous avez apporté les matériaux ?'),
(9239,'Vous avez apporté les matériaux ?'),
(9240,'Vous avez apporté les matériaux ?'),
(9243,'Vous avez apporté les matériaux ?'),
(9244,'Vous avez apporté les matériaux ?'),
(9245,'Vous avez apporté les matériaux ?'),
(9246,'Vous avez apporté les matériaux ?'),
(9257,'Je ne dois pas intervenir, $R.'),
(9259,'Ce chien galeux de Revilgaz a promis de gracier tout ancien de la Voile sanglante prêt à se retourner contre son capitaine ! Ce suceur de cale m''a demandé d''aller liquider mes vieux potes et de rapporter leurs bandanas comme preuve.$b$bJ''ai pas le cœur à faire ça, et je te le demanderai pas non plus. Apporte-moi de l''étoffe de soie et de la teinture rouge, et je ferai des copies convenables. Je dirai au baron que t''as retourné ta veste, mais je te préviens... la Voile sanglante va pas apprécier !'),
(9266,'Vous avez dû faire quelque chose de vraiment grave à nous ou à nos amis, $n. Quoi qu''il en soit, je suis là pour vous offrir un moyen de regagner nos bonnes grâces.$b$bComme vous le savez, le Berceau-de-l''Hiver est plutôt froid. Avec tous ces gobelins venus d''autres villes, un coup de main pour nous tenir chaud serait le bienvenu. Apportez-moi de l''étoffe runique et du charbon et je dirai du bien de vous. Mais attention, nos ennemis ne verront pas d''un bon œil que vous nous aidiez.'),
(9267,'Vous feriez mieux de réfléchir à deux fois avant de mettre les pieds à Cabestan, $n ! Le bruit de vos sales coups a circulé.$b$bMais vous avez de la chance : un navire vient d''arriver avec de nombreux blessés après un accrochage avec les Boucaniers de la Voile sanglante. C''est l''occasion de prouver que vous n''êtes pas une parfaite canaille. Donnez-nous un coup de main en apportant de l''étoffe de lin pour les bandages et des fioles vides pour les potions.'),
(9268,'Vous voulez de nouveau vous lier d''amitié avec les gobelins de Tanaris, $n ? Il nous faut des matériaux pour les voiles et les canons afin de repousser nos vieux ennemis, les Boucaniers de la Voile sanglante. Apportez-moi du tisse-mage et du fondant puissant et nous serons en bonne voie pour pardonner vos écarts.'),
(9269,'Je ne dois pas intervenir, $R.'),
(9271,'Je ne dois pas intervenir, $R.'),
(9317,'Si vous m''apportez huit runes nécrotiques prises sur les envahisseurs du Fléau, je peux vous donner une pierre à aiguiser consacrée. Elle devrait vous être d''une grande aide dans votre combat contre les serviteurs du roi-liche.'),
(9318,'En échange des runes nécrotiques des envahisseurs du Fléau, l''Aube d''argent vous donnera une fiole d''huile de sorcier bénie.'),
(9320,'En plus de nos autres fournitures, nous avons aussi un certain nombre de potions de mana majeures qui pourraient vous être utiles. Je vous en donnerai une en échange de quinze runes nécrotiques.'),
(9321,'En plus de nos autres fournitures, nous avons aussi un certain nombre de potions de soins majeures qui pourraient vous être utiles. Je vous en donnerai une en échange de quinze runes nécrotiques.'),
(9322,'Les flammes de Kalimdor brûlent-elles avec éclat ?'),
(9323,'Avez-vous déjà parcouru le continent ? L''illumination vous attend.'),
(9333,'Si vous m''apportez trente runes nécrotiques, je vous donnerai en retour la protection des mains de votre choix. Elles devraient vous être précieuses dans notre combat contre le Fléau mort-vivant.'),
(9334,'En échange des runes nécrotiques des envahisseurs du Fléau, l''Aube d''argent vous donnera une fiole d''huile de sorcier bénie.'),
(9335,'Si vous m''apportez huit runes nécrotiques prises sur les envahisseurs du Fléau, je peux vous donner une pierre à aiguiser consacrée. Elle devrait vous être d''une grande aide dans votre combat contre les serviteurs du roi-liche.'),
(9336,'En plus de nos autres fournitures, nous avons aussi un certain nombre de potions de soins majeures qui pourraient vous être utiles. Je vous en donnerai une en échange de quinze runes nécrotiques.'),
(9337,'En plus de nos autres fournitures, nous avons aussi un certain nombre de potions de mana majeures qui pourraient vous être utiles. Je vous en donnerai une en échange de quinze runes nécrotiques.'),
(9338,'Même si vous n''avez pas besoin des récompenses matérielles que nous offrons, ces badges restent le signe de notre confiance et de notre amitié mutuelles.$B$BApportez-les-moi. Je prendrai bonne note de vos services si vous allez au-delà de ce que le devoir exige.'),
(9341,'Vous avez grandement aidé notre cause, $n. Si vous le souhaitez, je peux vous proposer le tabard de l''Aube d''argent. Nous sommes fiers de vous compter parmi nos alliés.'),
(9343,'Vous avez grandement aidé notre cause, $n. Si vous le souhaitez, je peux vous proposer le tabard de l''Aube d''argent. Nous sommes fiers de vous compter parmi nos alliés.'),
(9386,'Avez-vous trouvé votre chemin dans l''obscurité ?'),
(9388,'Les feux ne doivent pas s''éteindre avant la fin de la fête !'),
(9665,'Ils doivent être fous pour croire que nous les laisserions établir des bases si près de l''une de nos capitales.$b$bNous allons les saigner jusqu''à ce qu''ils tournent les talons et se replient vers le sud.'),
(65593,'Ah, $n, vous revoilà. Avez-vous pu vous procurer les cœurs des amants ?'),
(65597,'L''incube a des talents martiaux, mais ses charmes illusoires sont son arme la plus redoutable. Faiblissez ne serait-ce qu''un instant, et le démon en profitera pour vous ensorceler.$B$BNe le laissez pas faire, $n.'),
(78088,'Vous avez trouvé quelque chose dans la tour ?'),
(78124,'Vous avez apporté quelque chose pour notre collection ?'),
(78127,'Vous avez apporté quelque chose pour notre collection ?'),
(78132,'Le heaume du Tueur de dragons appartenait autrefois à un grand commandant mort au combat. On dit que son âme tourmentée hante encore le lieu de sa mort.'),
(78133,'On raconte que le bouclier du Tueur de dragons est entre les mains d''un seigneur de guerre orc. Il l''a volé en pillant un village humain.'),
(78142,'Vous avez apporté quelque chose pour notre collection ?'),
(78143,'Vous avez apporté quelque chose pour notre collection ?'),
(78145,'Vous avez apporté quelque chose pour notre collection ?'),
(78146,'Vous avez apporté quelque chose pour notre collection ?'),
(78147,'Vous avez apporté quelque chose pour notre collection ?'),
(78148,'Vous avez apporté quelque chose pour notre collection ?'),
(78149,'Vous avez apporté quelque chose pour notre collection ?'),
(78261,'<Le coffre est là, vide.>'),
(78270,'Vous dites que vous allez entrer par effraction à Ombrecroc... :seule; ? Vous avez du cran !$B$BJe peux vous fournir des explosifs pour franchir la porte, mais il me faudra un bon de commande pour que ça ait l''air réglo dans les comptes. Un employé du coin en a sûrement un sur lui. Probablement quelqu''un qui bricole ou qui construit beaucoup.'),
(78676,'<Le coffre est là, vide.>'),
(78823,'Vous avez quelque chose pour moi, $c ?'),
(78830,'Comment se passe la chasse ? L''oiseau ne vous a quand même pas :battue; !'),
(79091,'Vous avez apporté quelque chose pour notre collection ?'),
(79092,'Vous avez apporté quelque chose pour notre collection ?'),
(79093,'Vous avez apporté quelque chose pour notre collection ?'),
(79094,'Vous avez apporté quelque chose pour notre collection ?'),
(79095,'Vous avez apporté quelque chose pour notre collection ?'),
(79096,'Vous avez apporté quelque chose pour notre collection ?'),
(79097,'Vous avez apporté quelque chose pour notre collection ?'),
(79360,'Du danger ? On n''a rien signalé de ce genre. Et nos coursiers du vent sont bien trop occupés pour passer leur temps à courir après des histoires de fantômes.'),
(79535,'Vous avez apporté quelque chose pour notre collection ?'),
(79624,'Qui toi ? Peut-être premier client de Skonk ?'),
(79677,'Toi trouver ingrédients ? Bientôt heure du dîner.'),
(79947,'Vous avez apporté quelque chose pour notre collection ?'),
(79948,'Vous avez apporté quelque chose pour notre collection ?'),
(79949,'Vous avez apporté quelque chose pour notre collection ?'),
(79950,'Vous avez apporté quelque chose pour notre collection ?'),
(79951,'Vous avez apporté quelque chose pour notre collection ?'),
(79952,'Vous avez apporté quelque chose pour notre collection ?'),
(80001,'Un foyer éteint. Le bois est même assez sec pour prendre feu.'),
(81857,'Vous vous êtes é:occupée; des draconiens ?'),
(81917,'Avez-vous trouvé un moyen d''affaiblir Calefactus, $r ?'),
(81947,'Vous avez apporté quelque chose pour notre collection ?'),
(81949,'Vous avez apporté quelque chose pour notre collection ?'),
(81952,'Vous avez apporté quelque chose pour notre collection ?'),
(81953,'Vous avez apporté quelque chose pour notre collection ?'),
(81954,'Vous avez apporté quelque chose pour notre collection ?'),
(81955,'Vous avez apporté quelque chose pour notre collection ?'),
(81956,'Vous avez apporté quelque chose pour notre collection ?'),
(82084,'Ces matériaux pour grimoire vont vous faire faire un sacré voyage !'),
(84155,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84156,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84157,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84158,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84159,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84160,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84161,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84162,'Avez-vous obtenu les objets dont j''ai besoin, $n ?'),
(84185,'Vous voilà de retour, $n. Il faut que vous me racontiez tout ce que vous avez découvert. Mais d''abord, occupons-nous de votre récompense.'),
(84203,'Êtes-vous $gprêt:prête; à me donner vos pièces Cœur-sauvage en échange de votre nouvelle capuche et de votre nouveau gilet Cœur-farouche ?'),
(84204,'Êtes-vous $gprêt:prête; à me donner vos pièces de Traqueur de bêtes en échange de votre nouvelle coiffe et de votre nouvelle tunique de maître des bêtes ?'),
(84377,'Je sais très bien où vous étiez ces derniers temps, $n.$B$BVous avez quelque chose à me montrer ?'),
(84395,'Vous avez apporté quelque chose pour notre collection ?'),
(84396,'Vous avez apporté quelque chose pour notre collection ?'),
(84397,'Vous avez apporté quelque chose pour notre collection ?'),
(84398,'Vous avez apporté quelque chose pour notre collection ?'),
(84399,'Vous avez apporté quelque chose pour notre collection ?'),
(84400,'Vous avez apporté quelque chose pour notre collection ?'),
(84401,'Vous avez apporté quelque chose pour notre collection ?'),
(84402,'Vous avez apporté quelque chose pour notre collection ?'),
(86574,'J''espère que cette livraison arrivera bientôt...'),
(86577,'Nous devons découvrir l''origine de la corruption qui transforme Gangrebois en une contrée sauvage hantée par les démons !'),
(86612,'Qu''est-ce que c''est ?'),
(86613,'Il faut juste, euh, qu''on ajuste notre site de fouilles et tout pourra repartir sur de bons rails !'),
(86614,'J''ai plein de corvées aujourd''hui, alors vous pouvez faire vite ?'),
(86615,'Il me faut ces papiers !'),
(86616,'Moins les trolls Vilebranche perturberont le flux des éléments, plus il sera simple de communier avec les élémentaires.'),
(86620,'N''effrayez pas les petits !'),
(86667,'Hein ? Qu''est-ce que vous voulez ?'),
(86746,'J''apprécie votre aide, $n. Ma tribu se méfie des autres, mais nous ne pouvons plus combattre les satyres seuls.'),
(86747,'Vous avez assurément fait vos preuves auprès de moi, $n, mais les autres membres de ma tribu sont plus difficiles à convaincre. Pour cela, il vous faudra poursuivre vos efforts contre les Legashi. Apportez-moi les cornes des satyres Legashi que vous aurez tués. Chaque lot que vous m''apporterez sera un symbole de vos services envers les Gueule-noire.'),
(86757,'Je crains pour ce qu''il adviendra de nos foyers si les orcs continuent de s''enfoncer plus profondément dans les forêts.'),
(86758,'Comment va la chasse ?'),
(86925,'Il faut que je trouve cette recette.'),
(87288,'Content de vous revoir ! Vous venez faire du commerce ?'),
(87295,'Il fait drôlement chaud aujourd''hui, pas vrai ?'),
(87346,'Mes conditions sont fermes. Aidez-nous dans notre détresse, et nous vous aiderons dans la vôtre.'),
(87492,'Soyez $gprudent:prudente; là-bas !'),
(87494,'Un''Goro, c''est la nature dans ce qu''elle a de plus sauvage et de plus indompté.'),
(87760,'Nous allons enfin résoudre ce mystère, et les animaux trouveront enfin la paix !'),
(88758,'Avez-vous trouvé une trace d''elle ?'),
(88807,'Il y a fort à faire dans notre lutte contre les Fouette-bile, et peu de bras pour le faire.'),
(89001,'Vous avez les fournitures ?'),
(89013,'Bonne chance pour récupérer ce miel. Si les guêpes commencent à vous tomber dessus, mon conseil : sautez dans l''eau !'),
(89015,'Vous avez la frousse à cause du requin ? Je vous en voudrais pas.'),
(89228,'Vous avez ce calmar ? À force d''en parler, j''commence à avoir un p''tit creux.'),
(90647,'Qu''est-ce qui vous amène au sommet, $c ?'),
(90702,'Je peux vous aider ?'),
(90813,'T''as quelque chose à m''montrer ?'),
(90865,'Avancez prudemment. Leurs yeux sont posés sur nous.'),
(91488,'Vous avez ces peaux, $c ? Je vois des nuages de pluie se former dans le ciel...'),
(91564,'Du succès dans vos fouilles ?'),
(91607,'Quoi de neuf, $gpaladin:paladine; ? Vous avez quelque chose pour moi ?'),
(91608,'Si les guêpes vous tombent dessus, ne revenez pas en courant ici. Ag''tor me ferait la peau !'),
(91610,'Vous avez eu de la chance à la pêche ? Je sens que les autres commencent à se lasser de mon ragoût de sabot-moussu.'),
(91611,'Vous doutez de la chasse au requin ? Je ne peux pas vraiment vous en vouloir.'),
(91697,'Avez-vous rencontré l''ancien Parle-pins, jeune $gami:amie; ?'),
(91732,'Êtes-vous déjà $gallé:allée; à la mine ?'),
(91736,'Une forte odeur de pomme vous pique le nez quand vous examinez l''appareil.'),
(91738,'Les yeux du sergent s''illuminent quand il remarque votre bouteille de calvados du Tonnerre...'),
(91740,'Oui ?'),
(91746,'Oui ?'),
(91751,'Du succès avec ces peaux de loup ?'),
(91753,'Qu''ont révélé vos études ?'),
(91754,'Vous avez un tas de terreau riche et fertile ? Vous en trouverez partout sur le versant sud de la vallée, là où la pluie ruisselle sur les pentes et entraîne la terre avec elle. Il forme un paillis avec les feuilles tombées des arbres et s''accumule à l''ombre, sous leurs branches.'),
(91755,'Combien de feuilles verdoyantes avez-vous trouvées ? Ces arbustes sont dangereux, mais le seul moyen d''obtenir la matière végétale médicinale, c''est de la prendre sur les plantes !'),
(91770,'Ah, rebonjour, petit être. Pardonnez-moi... si je ne suis pas... très sociable. La souillure gangrenée qui afflige Hyjal... s''infecte jusque dans mes racines et mon écorce. Ces vieilles blessures... me brûlent... suintent... Je ne souhaite que dormir.'),
(91794,'Vous m''apportez des symboles à exhiber ?'),
(91862,'Les gnolls sont les deuxièmes pires créatures que j''aie rencontrées jusqu''ici sur Azeroth.'),
(91883,'Avez-vous trouvé Zarrat ? Sa ruse est considérable.'),
(91899,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91900,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91901,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91902,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91903,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91904,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91905,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91906,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91907,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91908,'Encore une livraison ! Fantastique. Posez-la là-bas près du tas et nous pourrons parler de votre rémunération.'),
(91923,'Avez-vous trouvé Celastrus ?'),
(92009,'Vous n''êtes pas $gpassé:passée; par le Berceau-de-l''Hiver non plus, hein ? Pas grave, j''ai largement de quoi faire par ici en attendant !'),
(92011,'<Kaylaena parle toute seule en fouillant son atelier.>

... Où est-ce que j''ai mis cette micro-clé ?

Oh, ne faites pas attention à moi, j''ai déjà stabilisé les cellules de mana. La clé, c''est pour le PROCHAIN travail !'),
(92017,'Les hippogriffes cèdent leurs plumes sans difficulté, mais soyez $gprudent:prudente; : les chimères sont sujettes à la corruption, attirées qu''elles sont par les vapeurs sulfureuses. Elles peuvent être deux fois plus féroces que les oiseaux plus petits.'),
(92020,'Qu''est-ce que c''est que ce livre ?'),
(92065,'Mon sang bout quand je pense aux souffrances que nous avons endurées de la main de Varrox. Son règne sur les Legashi doit prendre fin.'),
(92066,'Je comprends pourquoi nous avons dû laisser les totems. J''espère seulement que les satyres ne les ont pas profanés.'),
(92070,'Savez-vous où est mon petit ? Je vous en prie, dites-moi quelque chose ! N''importe quoi !'),
(92109,'''Lut encore ! T''as ramené des trucs d''alchimie ?'),
(92110,'Ne t''en fais pas pour moi, je suis une grande fille. Je peux me débrouiller seule. Ne dis juste à personne que je me cache ici, c''est notre petit secret.'),
(92147,'Vous trouverez les nids des Aile-de-ver partout sur ce plateau. Apportez-moi leurs plumes comme preuve de vos coups portés contre eux.'),
(92317,'Avez-vous pu rencontrer Jereman ? J''espère que ses facéties vous ont $gmené:menée; à des réponses plutôt qu''à d''autres questions.'),
(92335,'Où en est votre recherche de quelque chose pour aider notre travail ?'),
(92421,'Que reste-t-il du Fléau envahisseur ? Avez-vous réussi à trouver des pièces de rechange convenables ?'),
(92433,'Comment va la chasse ? Vous avez des mini-burgers de cerf savoureux pour moi ?'),
(92434,'Retenez votre arme, $R.$B$BJe crois que vous verrez que cette clé ne suffira pas à franchir mes protections. Vous ne pensiez tout de même pas que nous laisserions une telle faille ouverte en des temps pareils ?'),
(92459,'L''archimage Modera dit le plus grand bien de vous. Qu''est-ce qui vous amène à Dalaran ?'),
(92461,'Aussi déplaisant qu''il soit de devoir abattre des créatures vivantes, cette main qui guide est nécessaire pour éviter une catastrophe dans notre patrie. C''est une leçon importante à apprendre pour quelqu''un comme vous.'),
(92463,'Il ne faut pas sous-estimer les cirrusailes. Elles n''ont peut-être pas l''air dangereuses, mais méfiez-vous des plus grosses. Plus elles sont grosses, plus elles sont méchantes !'),
(92481,'Salutations, $n. J''ai l''honneur et le plaisir de poursuivre vos études magiques.'),
(92500,'Où en est votre recherche de quelque chose pour aider notre travail ?'),
(92519,'Si vous pouvez leur trouver quelque chose contre la douleur, certains de ces patients ressortiront aussi vite qu''ils sont entrés.'),
(92533,'Ne portez pas trop longtemps leurs armes maudites ; nous ne savons pas encore quel mal on peut attraper en les manipulant.'),
(92594,'<Vous trouvez l''elfe en train de fouiller dans une boîte de petites pièces d''ingénierie.>'),
(92597,'Réaliser notre vrai potentiel en tant que fils et filles des Bien-nés est notre seule voie de salut. Les Façonne-vent ne valent guère mieux que les Al''Aketh, à s''humilier devant des créatures indifférentes venues d''autres mondes.'),
(92609,'Toi trouver ces belles plumes bien longues, hein ?'),
(92612,'Vous aviez besoin de quelque chose ?'),
(92727,'Ces criardes sont trop dangereuses pour qu''on les laisse nicher si près de Valanaar. Mais... ce sont le moindre de nos soucis.'),
(92743,'Pas de couronne, pas de discussion !'),
(92747,'Vous avez trouvé quelque chose ?'),
(92749,'Montrez-moi ces explosifs, $n !'),
(92751,'Vous avez un détonateur à distance ? Un détonateur normal ne fera pas l''affaire !'),
(92752,'Vos efforts à Hurlevent ont-ils porté leurs fruits ?'),
(92754,'Ma patience s''épuise, étranger.'),
(92817,'Vous avez peut-être tout votre temps, étranger, mais les miens sont en pleine guerre. Si vous comptez nous aider, dépêchez-vous.'),
(92834,'Je suis rarement d''accord avec les Façonne-vent, mais ils avaient raison d''écarter l''idée de traiter pacifiquement avec les Al''Aketh. Ma tentative de jouer la carte de la noblesse a coûté la vie à un ami cher, et c''est une erreur avec laquelle je devrai vivre jusqu''à la fin de mes jours.'),
(92844,'Pour chaque os qui vous manque pour cette tâche, je prendrai l''un des vôtres pour combler la différence.'),
(92846,'Prenez note de la couleur de leur chair et de leur fourrure, $r. Nous saurons si vous tuez l''un des nôtres, et un tel acte ne jouera pas en votre faveur.'),
(92847,'Ces bâtons sont peut-être la pièce manquante dont nous avons besoin pour sécuriser le reste de la vallée des Ossements. Allez, <Race>, servons-nous des méthodes des Gelkis avant leur prochaine découverte.'),
(92858,'Vous venez toucher la prime pour Ohk''zi ?'),
(92859,'Je suis tellement enthousiaste devant les possibilités alchimiques que cela ouvre !'),
(92872,'Même ce lieu de mort solennelle reçoit un afflux de matière nouvelle. La renvoyer ainsi vers la lumière est censé représenter l''attrait des graines d''une vie nouvelle.'),
(92878,'<Blaise pointe avec insistance la note qu''il vous a donnée.>'),
(92960,'Vous avez trouvé quelque chose de bizarre ?'),
(93016,'Avez-vous d''autres questions ?'),
(93037,'Je vous donne ma parole que je vous ferai part de mes soupçons une fois la tâche accomplie.$B$BPour le bien de notre clan, espérons que mes yeux m''ont joué des tours.'),
(93041,'Je ne m''attendais pas à vous revoir si tôt. C''est un mauvais présage ?'),
(93044,'Faites vite, $n. Nerlokh ne doit pas rester longtemps sans surveillance.'),
(93066,'Ah. Vous devez être l''étranger qui rend des services à Orgrul.$B$BQuelle chance vous avez d''être aussi $gnul:nulle; pour vous faufiler. Si mes éclaireurs ne vous avaient pas vu traîner vos gros sabots pour son compte, votre tête serait sur une pique ensanglantée.'),
(93176,'Je dois dire, quand même, que rien ne vaut le frisson de découvrir de nouveaux spécimens. Autrefois, je prenais plaisir à fouiller pour les trouver dans toutes sortes de boue et de crasse, mais j''en ai rarement l''occasion de nos jours.

En ce sens, ma petite couvée est à la fois une bénédiction et une malédiction. Comme elle demande énormément d''attention, je ne peux pas m''éloigner du marais.'),
(93197,'On dirait que vous avez quelque chose pour moi !'),
(93224,'Êtes-vous $grevenu:revenue; avec les totems ?'),
(93225,'Êtes-vous $grevenu:revenue; avec les totems ?'),
(93226,'Qu''est-ce qu''un étranger vient faire auprès de Gorhak ?'),
(93227,'Un étranger si loin dans le village ? Vous avez intérêt à venir pour affaires.'),
(93269,'Avez-vous terminé le voyage ?'),
(93362,'C''est fait ?'),
(93404,'<Woodwyrd se tient là, presque immobile. Il regarde à travers vous, comme vous auriez autrefois pu regarder à travers les fantômes de Shen''dralas.>'),
(93406,'Où en est la recherche du courrier disparu ? Je parie que ce sont ces yétis dans les collines près d''ici qui l''ont !'),
(93407,'La piqûre des épines est un faible prix à payer maintenant pour assurer notre sécurité future.'),
(93422,'Nous devons empêcher les druides Noirépine d''étendre l''emprise du Roi sauvage !'),
(93429,'Ça n''en a peut-être pas l''air, mais vous accomplissez un acte de miséricorde.'),
(93430,'Je n''attrape rien sans mon leurre porte-bonheur ! On risque bien de mourir de faim ici.'),
(93444,'Ghansurok est aussi toxique que féroce. Vous ne devez pas hésiter.'),
(93459,'<Vayn vous fait un signe de tête.>'),
(93461,'Cet endroit ne paie pas de mine, mais c''est chez moi.'),
(93521,'Qu''est-ce que c''est que ce livre ?'),
(93546,'Le fer ordinaire ne fera pas l''affaire, j''en ai peur. Vous comprenez sûrement pourquoi, maintenant.'),
(93568,'<Liranne prend le collier et l''examine. Elle tient doucement la plaque de métal dans son autre main, et esquisse un bref sourire en la lisant.>'),
(93574,'<Kog''thug a une lame sur votre gorge avant que vous ayez pu dire un mot.>'),
(93604,'Toi revenu ? Toi apporter sang, ou Kog''thug verser le tien !'),
(93606,'<Quolga vous regarde d''un air perplexe, en louchant presque.>$B$BQuoi toi vouloir à Quolga ? Kog''thug t''envoyer aussi ?'),
(93609,'<Mithera regarde vers les jardins. Elle ne vous a pas $gvu:vue; approcher, du moins pas avant que vous entriez dans son champ de vision.>

Rebonjour, $n. Je suis heureuse de vous revoir, même si je suppose que vous n''apportez pas de bonnes nouvelles.'),
(93615,'Avez-vous trouvé mes petits ?'),
(93617,'Nous ne sommes plus de simples proies !'),
(93644,'Vous avez besoin de quelque chose ?'),
(93678,'Vous avez parlé au mage ? Quelles réponses vous a-t-il données ?'),
(93680,'Qu''avez-vous trouvé ? Un tome ancien ? Une relique secrète ?'),
(93759,'Comment se passe la cueillette ?'),
(93787,'Vous revenez avec nos fournitures ?'),
(93797,'Chaque année qui passe à Zephras voit de moins en moins de gens doués pour la magie. $B$BJe suis heureux de voir de jeunes mages comme vous participer à nos plus anciennes traditions pour garder notre histoire et notre culture bien vivantes.'),
(93825,'Ce sont les arbres dont le bas de l''écorce est ombragé qui cachent le plus de mousse Voile-de-lune.'),
(93827,'La magie des harpies est brute et primitive ; les sages peuvent la façonner.'),
(93830,'Bois si tu en as besoin pendant que tu es à l''étang, du moment que tu remplis de nouveau l''outre avant de la rapporter.'),
(93831,'Sur la grande colline, si une forme sombre se dresse au-dessus de toi, baisse-toi et cache-toi !'),
(93833,'Les chouettes, élégantes et sereines, sont capables d''ôter la vie en un instant avec férocité. Sois sur tes gardes !'),
(93834,'Difficiles à voir avant de marcher dessus, et là, elles filent !'),
(93862,'Vous venez chercher ou déposer ?'),
(93925,'Toi montrer force, mais confiance venir lentement. Certains regardent encore avec yeux durs. Moi pouvoir aider toi gagner leur approbation.

Les Mort-bois portent des cordons enfilés de fines perles de terre rare, de pierres lisses et de durs présents de la montagne. Ces perles marquent le rang dans leur tribu. Apporte-moi ces signes pour prouver tes actes.

Pour chaque lot de huit perles que tu apportes, ton nom pèsera plus chez nous.
Va maintenant, et que le bois voie ta volonté.'),
(94004,'Quoi ?'),
(94212,'Venez, réchauffez-vous près du feu.'),
(94213,'Bonjour, $R. J''apprécie la compagnie, mais mon attention est ailleurs. Si nous n''avons pas d''affaires à traiter, passez votre chemin, je vous prie.'),
(94214,'Hé, pour la prochaine fois, évitez de foncer à toute vitesse sur un gobelin qui a un garde du corps ! On ne sait jamais ce qui peut arriver.'),
(94215,'<Vous approchez d''une créature qui se débat, manifestement prise dans de la soie d''araignée, à l''endroit exact qu''indiquait la commission.>'),
(94216,'Vous êtes là pour...$B$B<Ziz regarde autour de sa minuscule hutte d''un air soupçonneux et baisse la voix.>$B$BL''élixir ?'),
(94217,'Yarr, tu m''apportes mon élixir ?'),
(94218,'Si c''est TOI l''assassin dont les membres d''équipage n''arrêtent pas de me parler, eh bien, tu ferais mieux de réfléchir à deux fois avant de me foncer dessus, mon bonhomme !'),
(94220,'Il n''est pas sage de me prendre par surprise, $R. Parlez vite, et parlez bas.'),
(94222,'AAAH ! Oh... Moi croire toi ressembler à monstre de vase.'),
(94224,'Chut. Parlez moins fort. Je ne suis pas encore prêt à me battre.'),
(94225,'Quoi de neuf ?'),
(94226,'Vous venez pour votre raclée quotidienne ?'),
(94227,'<Le poulet... s''éclaircit la gorge ?>$B$BCot, cot.'),
(94228,'Dites-moi que c''est vous qui avez les bottes...'),
(94229,'Ouah ! J''ai failli ne pas vous voir. Je vous aurais peut-être vu venir plus tôt si un fichu ingénieur daignait enfin livrer ma commande.'),
(94230,'<La femme désemparée scrute la ferme voisine. Elle vous remarque un instant avant que vous ne la fassiez sursauter.>$B$BDites-moi que vous m''apportez une de mes commandes d''artisanat !'),
(94231,'Hé, HÉ, mon vieux, t''as jamais entendu parler d''un p''tit truc qu''on appelle la « discrétion » ? Épelle avec moi : D-I-S... CRÉTION. Tu vas faire sauter ma couverture !'),
(94232,'Nous avons affaire ensemble ?'),
(94233,'J''ai vu tout cet endroit brûler jusqu''aux fondations et ce donjon s''effondrer. C''était glorieux.$B$BJe ne m''attendais pas à ce qu''une bande de brigands essaie de se servir de cet endroit comme base d''opérations.'),
(94234,'Hé ! Regardez où vous marchez !'),
(94235,'Faites attention où vous marchez, $n ! Ce truc aime s''activer quand on s''y attend le moins, et on ne sait pas trop où il peut vous emmener quand personne n''est aux commandes.'),
(94236,'T''as la marchandise ?'),
(94237,'Vous venez acheter ou vendre ?'),
(94238,'<Sos''mol chantait faux une chanson improvisée bien avant votre arrivée. Il a continué à chanter, quoique plus bas, quand vous vous êtes $gapproché:approchée;. Il semblait un peu gêné, mais visiblement pas assez pour arrêter de fredonner au sujet de son ennui.>'),
(94239,'Circulez, s''il vous plaît, et essayez de ne pas attirer l''attention sur nous.'),
(94240,'Ah, vous avez l''air de venir faire une livraison. Prenez un moment pour reprendre votre souffle.'),
(94241,'QUOI ???'),
(94242,'Vous achetez ou vous vendez ?'),
(94243,'Besoin de travail ?'),
(94244,'Yarr, qu''est-ce que t''as à faire avec ce vieux Narkk ?'),
(94245,'Les inscriptions sont closes, mon pote. Et puis, t''as l''air un peu trop gros pour rentrer dans un de nos chariots.'),
(94246,'T''as quoi pour moi ?'),
(94247,'<L''homme se tient au garde-à-vous, scrutant le flanc de la montagne en direction de Dalaran. Il prend acte de votre présence d''un discret signe de la main, et vous invite à approcher.>'),
(94248,'Oh ! Parlez moins fort, je vous en prie ; inutile d''attirer davantage l''attention sur nous.$B$BVous avez quelque chose pour moi ?'),
(94249,'AAAAH ! Oh, c''est juste $gun:une; $R.$B$BSalut, $R !'),
(94250,'Yo ! Ce paquet est pour moi ?'),
(94251,'Toi venir chercher le vaudou ?'),
(94252,'Yo !'),
(94253,'Garde la tête basse, man ! Ils nous surveillent...'),
(94254,'<Le magus Tirth commence à vous lancer Métamorphose : poulet.>'),
(94256,'Bonjour, $gvoyageur:voyageuse; des cieux ! Cette étincelle dans votre regard me fait deviner que vous avez une livraison spéciale !'),
(94257,'Qu''est-ce qu''$gun:une; $R pourrait bien avoir à faire avec moi ?'),
(94258,'Minable $C apporter manger à Mudcrush ?$B$BSinon Mudcrush manger toi...'),
(94259,'Êtes-vous $gvenu:venue; aider le Cercle d''émeraude ?'),
(94260,'On ne sait jamais ce qui rôde dans la forêt.'),
(94261,'Salutations, $C tauren. J''espère que vous appréciez votre séjour à Reflet-de-Lune.'),
(94262,'On n''a rien à faire ensemble. Circule, mon pote.'),
(94263,'Où est-ce qu''un nain doit s''asseoir pour avoir un peu de paix et de calme par ici ?!'),
(94264,'Reculez, man.'),
(94265,'Bon, si vous n''êtes pas là pour faire des achats, qu''est-ce que c''est ?'),
(94266,'<Juo semble indifférente à votre présence, mais un léger frémissement d''oreille montre qu''elle vous a entendu approcher.>'),
(94267,'Dites-moi que vous venez me sortir d''ici, ou que vous m''avez apporté à boire...'),
(94268,'T''es pas mon patron, va-t''en.'),
(94269,'Regardez où vous marchez ! Ces os valent plus que trois squelettes entiers de $R !'),
(94270,'Parfois ami être ennemi, et essayer voler gourdin d''Ugbert.'),
(94271,'Que peut faire Taronn Plume-rouge pour vous ?'),
(94272,'Bonjour, $C.'),
(94273,'Reflet-de-Lune n''est pas un lieu de violence, mais je garde des armes en stock pour quand le moment l''exige.'),
(94274,'Écoutez, j''attends une TRÈS GROSSE livraison et je ne peux pas vous laisser dans le chemin.'),
(94275,'Que vous vouliez du métal ou de la viande, j''en ai à vendre.'),
(94276,'Tu veux quoi ?'),
(94277,'Yo ! Tu peux m''aider à réparer ça ?'),
(94279,'Salutations, $gvoyageur:voyageuse;.'),
(94280,'... et ensuite on pourra installer un réseau de fusées dans tout le... OH ! Mon Dieu, je ne vous avais pas vu ! Depuis combien de temps vous m''écoutez jacasser tout seul ?$B$BQuelle honte !'),
(94281,'L''autre jour, j''ai vu tout un troupeau de centaures galoper à travers la Désolace. L''un d''eux m''a regardé droit dans les yeux en passant, et je vous jure qu''il m''en veut maintenant !$B$BVous pourriez donner un coup de main à un gobelin ?'),
(94282,'<La vase gargouille avidement.>'),
(94283,'Faites attention où vous allez à Gangrebois, $R. Beaucoup s''y perdent et n''en reviennent jamais.'),
(94284,'Êtes-vous $gvenu:venue; vous joindre à moi pour la chasse ?'),
(94285,'Salutations, $gvoyageur:voyageuse;. Puis-je vous intéresser à un nouvel arc ?'),
(94286,'Ce que je fais ici ? Et VOUS, qu''est-ce que vous faites ici ?!'),
(94287,'Qu''est-ce que vous voulez ? Vous ne voyez pas que je suis très occupé ?$B$B<Durganon vous fixe droit dans les yeux en mordant énormément dans son pain.>'),
(94288,'Hé, une mission de reconnaissance, ça vous intéresse ?'),
(94289,'Oh là là ! Oh mon Dieu ! Oh non !'),
(94290,'Hein ? ... Hic !'),
(94292,'Oui ?'),
(94293,'Êtes-vous $gvenu:venue; vous joindre à moi pour étudier les mystères d''Ethel Rethor ?'),
(94294,'<La vase prend acte de votre présence en bavant abondamment.>'),
(94295,'Vous êtes $gle bienvenu:la bienvenue; au Sanctuaire d''émeraude, mais je suppose que c''est à Greta ou à Eridan que vous avez affaire, pas à moi.'),
(94296,'On dirait que vous êtes $gprêt:prête; à remettre de l''équipement.'),
(94297,'Vous cherchez à acheter un arc ?'),
(94298,'<Le gobelin regarde à gauche et à droite avant de lever les yeux vers vous.>$B$BLa voie est libre. Faites vite.'),
(94299,'Hein, quoi ?'),
(94300,'Éloigne-toi de mon vaudou !'),
(94301,'Que puis-je faire pour vous ?'),
(94302,'<La femme $r vous accueille d''un regard noir, mais vous laisse tout de même approcher.>'),
(94303,'J''ai les meilleures marchandises de tout le cratère d''Un''Goro !'),
(94304,'Hé, comment ça va ?'),
(94305,'Vous êtes $gperdu:perdue;, $R ?'),
(94306,'Vous êtes loin de chez vous, $R.'),
(94307,'Comment puis-je vous aider ?'),
(94308,'Va embêter maître !'),
(94309,'Vous pouvez vous joindre à moi, mais ne troublez pas ma méditation, je vous prie.'),
(94310,'Ouah ! Qu''est-ce que vous avez dans votre sac à dos ?'),
(94311,'Qu''est-ce que tu peux faire pour moi... hic !'),
(94312,'Gardez les pieds hors de l''eau si vous savez ce qui est bon pour vous !'),
(94313,'Vous êtes là pour la livraison ?'),
(94314,'Vous ne devriez pas être ici, $C.'),
(94315,'Vous êtes $gvenu:venue; nourrir le kodo ? Les visiteurs du refuge de Marshal adorent avoir l''occasion de la nourrir.'),
(94316,'Hm, vous devriez vous estimer $gheureux:heureuse; que je tolère votre présence non invitée dans ma tour. J''espère que c''est important.'),
(94317,'Vous puez la cupidité.'),
(94318,'Ooh, vous avez l''air fait d''excellents ingrédients ! Vous n''avez jamais rêvé d''être $gmélangé:mélangée; dans une potion ?'),
(94319,'Vous êtes là pour une livraison ? Sinon, j''ai bien peur de devoir vous renvoyer.'),
(94320,'Salutations.'),
(94321,'Oui ?'),
(94322,'Salutations, $gami:amie; du Cercle cénarien.'),
(94323,'Je n''ai pas pu m''empêcher d''être attiré par ce lieu en passant. Il est si étrange. Vous ne trouvez pas ?'),
(94326,'Mon temps est presque infini, mais tout aussi précieux. Parlez avec intention, ou partez sans un mot.'),
(94328,'<Un destrier spectral tout proche hennit sévèrement en guise de salut avant que Calliard ne dise un mot. Il hoche la tête pour l''approuver.>'),
(94334,'Vous vous rendez compte que vous mettez de la boue partout à chaque pas ? Si vous ne prenez pas la peine de vous essuyer les pieds en entrant, pensez à retirer vos chaussures avant de débarquer chez les autres.'),
(94337,'Salutations, j''ai bien peur qu''à moins que...$B$B<Hastings s''interrompt et examine votre équipement avec curiosité.>$B$BPardonnez ma question, mais est-ce que vous faites bip ?'),
(94340,'Besoin de composants, $gpaladin:paladine; ?'),
(94346,'Salutations, j''espère que vous êtes le coursier que j''attendais ; sinon, j''ai bien peur que vous deviez faire demi-tour et rentrer chez vous.'),
(94347,'Les réserves s''amenuisent. Il en reste encore plein si vous avez gagné votre grade, mais n''espérez pas de rabais.'),
(94350,'<Le corps devant vous est immobile.>'),
(94351,'Salut, je parie que vous avez la livraison que j''attendais !'),
(94352,'À quoi dois-je le déplaisir de cette rencontre ?'),
(94355,'Excusez-moi, $gvoyageur:voyageuse;, mais nous n''acceptons pas de visiteurs pour le moment.'),
(94358,'J''ai dit va-t''en !'),
(94360,'Maître parti ! T''as marché ? Vite, vite, faut conclure marché !'),
(94373,'La patience, $Gmon gars:ma fille;, c''est la plus belle vertu de la terre. Elle a vu les montagnes s''effriter et les rivières creuser des vallées, lente et têtue, comme un vrai nain. La terre t''appelle maintenant, car des ennuis se préparent à l''horizon. Reviens $gvictorieux:victorieuse;, et tu seras un pas plus près d''être entier.$B$BD''autres envieront peut-être ta sagesse, mais c''est leur fardeau à porter.'),
(94375,'Ahh, te revoilà. Si t''as la pierre, c''est que la montagne t''a vraiment choisi. Je te donnerai le totem qu''elle a promis. Mais si tu reviens les mains vides, file ! Le chemin n''est pas pour ceux qui oublient leur voie.'),
(94466,'Ouais, j''ai presque tout ce qu''il faut pour le sapta de feu, $N ; il me manque juste le goudron de feu et la bourse du voyant. Le goudron, ce sont les géomanciens Rat des tunnels qui le portent, dans les grottes kobolds au nord. La bourse, il faudra l''arracher à un voyant Brisepierre dans les collines du sud. Ces ingrédients sont liés à la flamme, comme doivent l''être tous les vrais saptas. Leurs liens élémentaires rendent notre art puissant.'),
(94467,'Le brasero vous arrive environ au tiers de la taille, avec des inscriptions noircies le long de ses montants en métal lisse. Le métal ne montre aucune trace d''usure due aux intempéries, et la vasque posée à son sommet est fraîche au toucher. $B$BLe mont Rochenoire se dresse au loin, bien visible depuis ce lieu sacré, comme pour l''honorer.'),
(94468,'Ouais, $N ? Qu''est-ce que t''as là ?'),
(94479,'Oui ?'),
(94556,'Hm ?'),
(94615,'J''ai autant envie que ce vieux Demar de savoir ce qui est arrivé aux chevaux. Après tout, c''est eux qui me font vivre.'),
(94617,'Je vais me faire un chapeau avec cette sale bestiole, croyez-moi !'),
(94669,'Alors, ce sera quoi ?'),
(94679,'Cette vermine est morte ?'),
(94727,'Toi vouloir quoi ? Moi pas droit parler aux inconnus.'),
(94734,'Toi avoir manger ?'),
(94745,'Abreuvez ces plaines du sang du crépuscule ! Ces terres appartiennent à la Horde !'),
(94768,'Le lâche se cache sûrement au fond de sa forteresse. Apportez-moi sa tête, que nous mettions fin à ce fléau.'),
(94842,'Certains pensent que le travail du bois, c''est un boulot de simplet. Ils se trompent lourdement. Des compétences comme la botanique et la chimie peuvent mener loin dans ce métier.'),
(94843,'On les fait pousser, on les coupe, et on les refait pousser. C''est un beau cycle.'),
(94858,'Je n''ai pas grand espoir qu''il en reste beaucoup, mais j''ai besoin de savoir.'),
(94872,'Qu''est-ce qu''un étranger vient faire auprès de Gorhak ?'),
(94873,'Un étranger si loin dans le village ? Vous avez intérêt à venir pour affaires.'),
(94877,'Nous avons tenu jusqu''ici, et nous ne reculerons pas maintenant. Montrez à ces cultistes du crépuscule la ténacité des humains !'),
(94879,'Le Marteau du crépuscule est dogmatique, mais guère organisé. Vous trouverez sans doute leurs pages éparpillées dans tout Clairbois.'),
(94881,'Vous ne devriez pas avoir trop de mal à trouver des charmes sur les lanceurs de sorts du Marteau du crépuscule. Ils semblent les garder jalousement.'),
(94885,'Qu''avez-vous trouvé ?'),
(94890,'Quel meilleur rapport qu''une victoire totale ?'),
(94891,'Votre expédition a été un succès, j''espère ?'),
(94892,'Avez-vous trouvé le maréchal ?'),
(94893,'Je suppose que ce n''était qu''une question de temps avant que quelqu''un vienne poser des questions sur Ryan. 

Quand sa famille a été tuée pendant l''invasion des orcs, quelque chose a changé en lui. Sa vendetta contre la Horde est passée du sens du devoir à une haine dévorante. J''ai essayé de le convaincre de venir vivre avec mes parents et moi ici, à Hurlevent, mais il n''a pas voulu bouger. Il a juré de rester jusqu''à avoir purgé son foyer des orcs.

Nous ne nous sommes plus parlé depuis.'),
(94894,'Des nouvelles de Farholde, hein ? Après tout ce temps, le chevalier-commandant a-t-il enfin entendu raison ?'),
(94923,'Ooh... Ellie va être tellement en colère si elle découvre que j''ai perdu ce chapeau.'),
(94925,'Les lions chassent en meute, $c. Prenez garde à ne pas vous faire encercler.'),
(94928,'T''as quoi pour moi ?'),
(94929,'Oui ? Qu''est-ce que... c''est quoi, cette odeur de musc ? C''est atroce.'),
(94931,'Ces lames de scie ne sont pas faciles à trouver. Toutes celles que vous pourrez rapporter nous feront gagner beaucoup de temps et de ressources.'),
(94961,'Apporte doigts, *ensuite* moi montrer trésor.'),
(94968,'A-t-on localisé le chef ?'),
(94972,'Vous avez trouvé quelque chose d''intéressant ?'),
(94974,'Vous avez les matériaux ?'),
(94975,'La vengeance naît mieux du sang.'),
(94981,'Avez-vous rassemblé les matériaux ?'),
(94982,'La menace a-t-elle été éliminée ?'),
(94983,'Alors ? Qu''avez-vous trouvé ?'),
(94984,'Vous avez trouvé quelque chose d''intéressant ?'),
(94999,'Quelque chose à signaler ?'),
(95006,'Qu''avez-vous appris d''Orokai ?'),
(95027,'Guettez les chouettes de Hyjal qui volent dans les arbres. Elles sont blanches ! Faciles à repérer au milieu de tout ce vert et ce brun.'),
(95036,'Faites confiance à la Lumière pour guider votre lame. Mais la Lumière a besoin d''une bonne lame à guider.'),
(95041,'Où en est la récupération des données ?'),
(95042,'Les gemmes de Kor peuvent servir à de grands actes de malveillance. Loin de moi l''idée de juger si vos intentions sont pures. Cela m''est égal.'),
(95065,'Vous avez le matériel de pêche ?'),
(95107,'Le chef ne se battra pas seul. Amenez vos propres gardes et vos proches pour vous aider au combat.'),
(95111,'Vous avez besoin d''une lame, $C ?'),
(95120,'J''ai beaucoup de pain sur la planche, $r, fais vite.'),
(95121,'Le secret des yeux de murloc, c''est qu''il faut les cuire très vite. Comme ça, on sent encore le goût de la saumure !'),
(95122,'Les canons de la mer de l''Est, c''est une chose. N''importe quel gobelin peut gérer quelques feux d''artifice. Ce sont les pillards qui me font peur. Des fous furieux à l''écume aux lèvres qui brandissent des haches ? Non merci !'),
(95123,'Vous avez la poudre ?'),
(95124,'Tuer Lamora, c''est pour se venger. Reprendre son butin, c''est pour rentrer dans nos frais.'),
(95126,'Ott a-t-il pu exécuter la commande ?'),
(95140,'C''est fait ? La bête est-elle morte ?'),
(95156,'Vous avez trouvé ce que vous cherchiez ?'),
(95161,'Oui ? De quoi avez-vous besoin ?'),
(95163,'Ne vous en faites pas s''ils mordillent un peu. Mes cochons ont une âme de guerrier !'),
(95183,'Pas toutes pierres pareilles. Certaines bonnes. Certaines plus bonnes.'),
(95195,'Vous semblez porter un lourd fardeau, $n. Qu''y a-t-il ?'),
(95196,'Tu m''as suivi d''un peu trop près à mon goût, mais on dirait que personne ne t''a suivi.'),
(95204,'Qu''avez-vous là, $c ? Un morceau savoureux ?'),
(95212,'Vous avez l''air d''avoir froid, $c. Comment va la chasse ?'),
(95213,'Qu''est-ce que vous avez là ?'),
(95214,'J''espère que vous avez de bonnes nouvelles pour moi ?'),
(95216,'N''importe quel idiot vous dira que le mode de transmission le plus puissant passera toujours par le sang.$B$BJe dois voir cette souche de mes propres yeux !'),
(95217,'Ne vous relâchez pas, $n. La forge, ce n''est pas pour les paresseux !'),
(95254,'Comment ça va, $r ?'),
(95261,'Quand on attrapera cette chose... oh oh... plus personne ne se moquera du vieil Argo !'),
(95267,'Est-ce que... est-ce que ce monstre est mort ?'),
(95273,'Les Mort-bois seront nombreux dans leur repaire ; n''y allez pas $gseul:seule; !'),
(95285,'Des questions, recrue ?'),
(95288,'Comment se passe l''entraînement ? C''est juste trancher quelques gorges. J''ai de grands espoirs pour toi, gamin.'),
(95293,'T''as de la chance que j''te fende pas de la proue à la poupe pour avoir mis les pieds sur mon navire, marin d''eau douce ! Donne-moi une seule raison de pas te faire passer sous la quille tout de suite !'),
(95296,'Une livraison du port de Mèche-poudre, hein ? Et de la part de Friz, en plus. Bonne chance avec ça, mon pote. Faut se lever de bonne heure pour me la faire, celle-là !'),
(95317,'Beurk, les odeurs qui sortent de ce coin me brûlent les narines. On dirait qu''il y a quatre zones distinctes en activité dans ce camp de démonistes, mais je n''arrive pas à m''approcher assez pour voir ce qu''ils y font.

J''espère que vous trouverez quelque chose qui nous dira ce qu''ils fabriquent ici. Ces invocateurs de démons n''ont pas l''air très malins.

Quoi qu''ils fassent, ce n''est certainement pas naturel, raison de plus pour les faire déguerpir au plus vite.'),
(95318,'Ah, vous voilà de retour.

<Gangrepichenette ricane de plaisir.>

Dites-moi, ces hurlements que j''entends ont-ils un rapport avec la petite tâche que je vous ai confiée ?'),
(95319,'Vous m''avez apporté les cristaux ?'),
(95321,'O-oh ! $gJustement le:Justement la; $r que je cherchais !'),
(95326,'Alors ? Vous avez découvert qui a pris mes affaires ?'),
(95327,'Ce serait pas une livraison de Ruzzgot s''il y avait pas un peu de sang dessus. Je suppose que vous vous êtes bien $gamusé:amusée; ?'),
(95328,'Vous avez quelque chose pour moi, $C ?'),
(95330,'On dirait que vous avez une livraison pour moi.'),
(95378,'Vous êtes de retour ? Déjà ?

Vous les avez tués ?

J''ai eu l''impression que les protections de la cage se sont dissipées, mais je suis enfermé ici depuis si longtemps que c''est difficile à dire. Surtout avec toute cette énergie gangrenée autour.'),
(95380,'C''est toi, foule-la-terre ? Tu as une mine affreuse, et bien plus couverte de vase qu''avant.

Mais j''espère que tu as apporté la vase, hein ?'),
(95383,'Beurk, pas besoin de me dire d''où vous venez. Vous empestez le port de Mèche-poudre.'),
(95418,'Alors, le Marteau du crépuscule a trouvé quelque chose dans la terre ? Vous avez eu raison de bannir ce mal, $n. Si ça intéresse ces fanatiques, il ne faut pas s''y fier.'),
(95420,'<L''ogre massif vous rote au visage.>

Quoi minuscule créature apporter à Clugfist ?'),
(95424,'Toi pas écraser, toi pas rester !'),
(95425,'Toi vouloir quoi ? Apporte Cogne-crâne maintenant !'),
(95426,'Alors... ? Du succès avec ces fournitures ?'),
(95427,'Plus tuer amis ! Chogg''Zac mourir aujourd''hui !'),
(95433,'Crag''rog dire toi rejoindre lui au combat. Quoi toi apporter au puissant Clugfist ?'),
(95472,'Larbin ? Pourquoi tu me donnes ça...'),
(95511,'Avez-vous fait votre choix ? Ces sabres sont de la plus haute qualité et sont élevés à Darnassus depuis des générations.$B$BVous ne trouverez pas de compagnon plus fidèle.'),
(95534,'Hm ? Vous enquêtez sur un mystère à Strahnbrad ? Bah, cette vieille ville fantôme n''a rien de spécial.'),
(95561,'On ne vous dit jamais à quel point être parent, c''est improviser au fur et à mesure. Tout le monde a l''air de trouver ça si facile.'),
(95562,'Les fantômes de ce village réclament vengeance, $n. Et nous devons la leur donner.'),
(95568,'Les plantes de Hyjal luttent pour survivre face à la corruption gangrenée, mais vous devriez trouver de la vie en fleur si vous regardez dans les sous-bois.'),
(95569,'Avez-vous trouvé des œufs de chouette abandonnés ?'),
(95601,'Moi attendre ici amis. Penser faire mal tête de Clubtoe.'),
(95613,'Je sais que quelques bougies sont un petit geste au regard de tout ce que nous faisons ici, mais si je prends soin des vivants, je dois aussi prendre soin des morts.'),
(95621,'Les restes de la flotte de Daelin Portvaillant qui arborent encore sa bannière sont aussi pourris et barbares que l''amiral lui-même l''était avant sa mort.$B$BJe ne sais pas pourquoi ils sont si loin de Tiragarde, mais ce n''est sûrement pas bon signe.'),
(95646,'Ces eaux abritent une vie unique, dans une saumure qui donne autant qu''elle prend.'),
(95682,'Nous sommes ici pour accomplir une tâche importante. Si vous pouvez aider, prouvez-le.'),
(95697,'Sangliers d''élevage, rampants d''élevage... et quoi ensuite, des raptors d''élevage ?'),
(95748,'Avez-vous trouvé la tablette ?

J''espère que les Scalpessang ne vous ont pas causé trop d''ennuis. S''ils l''ont fait, j''espère que vous les avez tués pour ça.'),
(95769,'Du succès avec cette étoffe runique ?'),
(95775,'$n ! Vous voilà de retour indemne, et à peu près en un seul morceau, semble-t-il. Venez vous asseoir et dites-moi : vous êtes-vous $gaventuré:aventurée; dans les ruines de la Cité engloutie ?'),
(95787,'Je me demande si mes amis de la Ligue des explorateurs ont eu vent de cette île surgie des flots...

Oh ! $n, vous voilà de retour. Avez-vous visité les ruines trolls ? Avez-vous trouvé de nouvelles légendes ?'),
(95788,'Êtes-vous $gallé:allée; dans la légendaire Cité engloutie ? Qu''avez-vous trouvé ?

Venez, je veux entendre tout ce que vous avez vu, dans les moindres détails, si vous avez le temps.'),
(95793,'Chaque démon qui tombe nous rapproche un peu plus de la paix dans ces montagnes.'),
(95803,'Pourquoi vous adressez-vous à moi, $C ?'),
(95805,'<La fumée de l''encens s''élève vers le ciel.>'),
(95809,'Je suis plus qu''inquiet pour lui !'),
(95810,'Vous êtes là pour les fouilles ?'),
(95882,'Parlez moins fort. Les humains nous surveillent toujours.'),
(95883,'<La pierre d''offrande est d''un calme inquiétant.>'),
(95885,'<La pierre d''offrande est d''un calme inquiétant.>'),
(95912,'La menace orque semble sans fin, et la détermination de nos soldats faiblit. Si nous ne faisons pas bientôt quelque chose contre leurs chefs, je crains que ce combat soit fini avant même d''avoir commencé.'),
(95913,'<Tessa ne lève pas les yeux, tandis qu''elle essaie désespérément d''endormir son bébé qui pleure.>$B$BChut, chut. $GLe gentil et fort:La gentille et forte; $c va nous aider pendant que papa est parti.'),
(95926,'Bonjour, je peux vous aider ? Ah oui, $n.

Pardonnez-moi, j''avais oublié votre course. Êtes-vous $grevenu:revenue; avec le fragment de cristal ?'),
(95928,'Avez-vous apporté les cristaux ? J''ai lu les rapports d''un de nos confrères qui est passé par là. Il dit avoir vu des « raptors élémentaires ».

De toute ma vie, je n''ai jamais rien vu de tel, mais je sens qu''il doit y avoir un lien entre les cristaux et ces créatures.'),
(95934,'Pour être honnête, je ne suis pas sûr qu''on puisse arracher la draconia cubique du sol à mains nues. Si vous avez du mal à en obtenir, revenez ici et je vous prêterai de la dynamite.'),
(95935,'Vous avez des brûlures partout. Comment vous vous êtes fait ça ?'),
(95936,'Vous êtes $gcouvert:couverte; de brûlures et d''entailles, $C. Ça a dû être toute une bataille !'),
(95943,'T''as trouvé mes affaires ?'),
(95955,'Tu trouves ces crocilisques le long des rivières. Mais t''approche pas trop d''eux, hein. Héhéhé.'),
(95957,'Ah, c''est encore vous. Comme je l''ai dit, je ne peux pas retourner à Farholde pour l''instant.$B$BMais je ne dirais pas non à une autre chope de quelque chose de fort.'),
(95975,'Content de vous revoir, $n. Avez-vous trouvé mon mari ?'),
(95983,'Quoi encore ?'),
(95984,'Je pense que ça va sans dire, mais c''est vous qui utiliserez ce sifflet.'),
(95986,'Si vous me parlez, je suppose que le lion est mort ?'),
(95988,'Quand on a le moral à zéro, il faut tout déverser. Au propre comme au figuré.'),
(95991,'T''as pu bien les voir ? On dirait qu''il rôde le long des rivières dans tout le coin !'),
(95999,'Qu''avez-vous là, $R ?'),
(96009,'Le moulin est juste au nord-ouest d''ici, si tu arrives à passer les crocos et les murlocs.'),
(96010,'Je préfère ne pas attirer davantage l''attention des centaures sur moi ou sur les miens tombés au combat, sinon j''irais chercher les cristaux moi-même.'),
(96015,'Il y a quelque chose de bizarre chez les ogres dans les mines. Ils semblent presque dociles. Quoi que leur fasse le Marteau du crépuscule, ils se sont rendus complètement vulnérables.'),
(96018,'Content de vous revoir, $N.'),
(96026,'Forgerons minus changer pierres en pierre lourde. Génie. Peut-être toi acheter à eux ?'),
(96031,'Oui, je peux vous enseigner.'),
(96044,'Oui, je peux vous enseigner.'),
(96063,'J''espère que ça ne vous dérange pas que je ne vous dise que le strict nécessaire sur les détails de mon invention. Faut protéger mes secrets de fabrication, vous comprenez ?'),
(96075,'Vous m''avez rapporté ces documents ?'),
(96076,'Vous m''avez rapporté ces curiosités ?'),
(96081,'Alors, vous avez réussi à obtenir l''étoffe que je vous ai demandée ?'),
(96082,'Comment vont les soldats ?'),
(96084,'Sans connaître la cause de leur maladie, je ne peux pas faire grand-chose pour soigner ces gens.'),
(96085,'J''aimerais pouvoir mieux vous guider, mais tout cela est très loin de mon domaine d''étude.'),
(96087,'Vous m''avez rapporté ces registres ?'),
(96088,'Vous m''avez rapporté ces reliques ?'),
(96103,'Vous apportez quelque chose des plaines ?'),
(96104,'Je fabrique des sifflets et des appeaux depuis que je suis jeune. C''est un savoir-faire utile pour chasser certaines proies.'),
(96105,'Vous venez annoncer votre victoire ?'),
(96108,'Prenez garde, en récoltant le venin des vipères, à ne pas y succomber vous-même.'),
(96109,'Comme nous, les lions chassent en meute. Restez sur vos gardes et veillez à ne pas vous faire encercler.'),
(96126,'Je suis content que quelqu''un m''ait enfin trouvé. Je ne sais pas combien de jours de plus j''aurais pu survivre.'),
(96130,'Avez-vous trouvé le grand loup ?'),
(96137,'Qu''avez-vous là ?'),
(96139,'Vous avez trouvé quelque chose ? Je n''ai pas grand espoir.'),
(96252,'Je pleure que le sang de mes sœurs n''ait même pas refroidi avant qu''on arrache ces biens précieux à leurs corps.'),
(96262,'Croa ?

Ah, vous dégagez une fraîcheur de pin bien particulière ! Avez-vous ramassé les pommes de pin que je vous ai demandées ?

<La corneille penche la tête sur le côté, l''air amusé.>'),
(96264,'Déjà de retour ? T''as trouvé quoi ?'),
(96294,'Qu''est-ce que c''est ?'),
(96301,'La puissance du Puits d''éternité et ses divers effets semblent toujours changer.'),
(96302,'C''est une tâche aussi honorable qu''obligatoire. Rien ne presse ; en fait, une méditation réfléchie au préalable apaise l''âme. Une volonté concentrée donne plus de force au rituel.'),
(96321,'Que m''as-tu apporté, foule-la-terre ?'),
(96332,'Par le sang et le tonnerre !'),
(96334,'Qu''est-ce que c''est, $c ?'),
(96335,'Et si on arrêtait de papoter pour se concentrer sur comment me sortir d''ici !'),
(96337,'<Vous trouvez un petit coffre en or enterré dans un trou peu profond. Quoi qu''il contienne, ce n''est pas bien gros.>'),
(96390,'Comment ça s''est passé ? Tu leur as réglé leur compte ?'),
(96391,'Oh, qu''est-ce que c''est que ça ?'),
(96393,'De quoi avez-vous besoin, $gcitoyen:citoyenne; ?'),
(96403,'<Thom semble se frotter les mains machinalement en vous regardant.>'),
(96435,'<Ce doit être le tas d''os dont parlait Gangrepichenette. Il semble bien y avoir de la vase en quantité.>'),
(96603,'Cette perturbation de la magie nous inquiète tous énormément. Elle a été si importante que la barrière arcanique qui protégeait Dalaran pendant notre reconstruction est soudain devenue impossible à maintenir. Nous avons dressé des protections moindres, mais cela nous laisse tout de même dangereusement vulnérables.

Nous espérons pouvoir découvrir bientôt la cause de cette perturbation. Toute aide que vous apporterez à cette entreprise améliorera sûrement votre réputation et l''estime que vous porte le Kirin Tor.'),
(96606,'Avoir les compétences pour survivre en pleine nature est essentiel. $gUn aventurier bien reposé et bien préparé:Une aventurière bien reposée et bien préparée; a bien plus de chances de survivre à ce mode de vie.'),
(96609,'Mon peuple égaré suit une voie qui le mènera à sa perte, et je n''ai guère envie de retourner à Lune-d''argent pour constater de mes propres yeux à quel point nous sommes tombés bas.

Pourtant, je dois avouer que certains raffinements de ma patrie me manquent.'),
(96616,'Vous avez apporté les plantes ? Ma vue n''est plus ce qu''elle était depuis la guerre, et depuis ma blessure, je ne suis plus aussi solide sur mes jambes que quand j''étais un jeune orc.

<Ortak sourit tristement.>

Tel est le prix de la guerre et du temps.'),
(96627,'Vous êtes là pour apprendre à camper en pleine nature ?'),
(96628,'Vous êtes là pour apprendre à camper en pleine nature ?'),
(96629,'Un bon feu de camp est la base de tout bon campement.'),
(96630,'Vous êtes là pour apprendre à camper en pleine nature ?'),
(96634,'Un bon feu de camp est la base de tout bon campement.'),
(96652,'Vous êtes là pour apprendre à camper en pleine nature ?'),
(96655,'Un bon feu de camp est la base de tout bon campement.'),
(96661,'Un bon feu de camp est la base de tout bon campement.'),
(96770,'La nécromancie troll est un art insidieux, et seuls les trolls d''un tempérament particulièrement malade et tordu la pratiquent. Zum''rah ignore qu''il n''est pas le seul à pouvoir animer les morts, et perdre la tête n''est que le début de ses ennuis.'),
(96772,'Avez-vous récupéré le journal ?'),
(96773,'Les méthodes et les moyens des membres du Fléau sont mystérieux et ésotériques, même pour les mages érudits du Kirin Tor. Certains supposent que leur magie est par nature apparentée à la magie élémentaire, peut-être une force qui serait l''antithèse de la Lumière.$B$BD''autres supposent que leur magie est puisée dans le royaume des esprits lui-même, par de petites déchirures dans le voile entre la vie et la mort. Plus nous récupérerons d''artefacts du Fléau intacts pour les étudier, plus notre compréhension sera complète.'),
(96781,'Je me demande bien ce qu''ils cherchent dans ces ruines.'),
(96782,'Il y a fort à parier que nous aurons ces objets de famille avant même que Barton remarque que ses rapports ont disparu.'),
(96786,'Ah, $n, je vois que vous êtes $grevenu:revenue; de Stromgarde.'),
(96796,'Bon, où est-ce que j''ai mis ce convertisseur toroïdal...'),
(96800,'J''ai parfois l''impression que cette thèse est maudite.'),
(96811,'Qu''avez-vous trouvé ?'),
(96822,'Avez-vous fait ce que je vous ai demandé ?'),
(96825,'Avez-vous trouvé les fruits ?'),
(96873,'Qu''avez-vous pour moi, $n ?'),
(96875,'Oui ?'),
(96876,'Quelque chose à faire ?'),
(96877,'Oui ?'),
(96912,'J''espère bien ne pas apprendre que vous avez employé une stratégie minable de tricheur pour réussir ce défi. Seuls les nigauds truquent les duels !'),
(96913,'Comment ça va, mon pote ?'),
(96916,'Comment ça s''est passé ? Vous avez repoussé vos ennemis devant vous ? Entendu les lamentations de leurs femmes ? Tout le tralala ?'),
(96957,'Avez-vous rassemblé les os que je vous ai demandés ? Je suis sûr que ça paraît une demande étrange.

Certes, c''est bien plus lent pour quelqu''un comme moi de les ramasser. Je ne peux tenir délicatement qu''un nombre limité d''os dans mes serres avant de les réduire en poudre par accident.

<Marrosis soupire, l''air agacé.>

Et avant que vous ne demandiez : non, je n''ai aucune intention de construire un sanctuaire. C''était SON idée. C''est la dernière fois que je lui demande des idées, à elle ou à sa volée.'),
(96971,'Oh, vous êtes déjà de retour ? Avez-vous eu l''occasion d''utiliser la fourrure de renard que je vous ai donnée ? Je vous promets que le résultat sera amusant.

<Renalard vous sourit d''une bouche pleine de trop nombreuses dents.>'),
(96979,'Je dois passer plus de temps dans les collines. Cet air raréfié exige beaucoup du corps.'),
(96987,'Alors ? T''as trouvé leur bibliothèque ? Y a forcément quelque chose de bien là-dedans.'),
(96988,'L''intérêt de ces noyaux, c''est qu''ils sont puissants. L''inconvénient, c''est que les assemblages le sont aussi. Bonne chance.'),
(96991,'Si vous cherchez un endroit où vous reposer, essayez les ruines de l''auberge, juste un peu plus bas sur la route au sud d''ici.'),
(96998,'Les jours passer plus vite...'),
(96999,'La vie au bord de la mer ? Ça doit être chouette, la côte.'),
(97001,'Êtes-vous déjà $grevenu:revenue; de Hyjal ?'),
(97005,'Il nous a fallu nous y mettre à six pour vaincre une de ces créatures, et elle a quand même réussi à tous nous tuer sauf moi et un autre avant que nous puissions l''abattre.$B$BSi loin des terres de l''Alliance, je devrais laisser tomber. La Lumière sait que je ne perdrai pas le sommeil pour quelques taurens sauvages ou brutes orques. Mais l''honneur de mes frères tombés exige que j''agisse.'),
(97009,'Les démons sont faits pour être tués. Avec leurs propres instruments cruels, nous hâterons leur mort.'),
(97047,'<Le jeune homme dans la cage est en proie à la panique. Il arrive à peine à aligner deux mots.>'),
(97049,'Bonjour, je peux vous aider ?

Ah oui, $n. Avez-vous récolté l''essence de vase suintante dont je vous ai parlé ?'),
(97119,'J''ai l''impression de déjà sentir ces mini-burgers de cerf savoureux.'),
(97130,'La magie du sang gurubashi est fort déplaisante, mais tout de même fascinante. Saviez-vous que les anciens empires trolls lançaient périodiquement un rituel appelé « Lune de sang », qui provoquait volontairement une folie et une soif de sang insatiables dans toute leur population ?$B$BPourquoi infliger délibérément une période de chaos et de carnage impitoyables à son propre peuple ? Dans quel but ? C''est profondément fascinant d''un point de vue universitaire, mais je frémis en pensant à la brutalité de la vie dans une telle culture.'),
(97170,'Une fois que vous saurez monter à cheval, vous pourrez partir en voyage avec votre monture dans le monde entier.

C''est sûrement plus rapide que de courir partout. Mais je ne vous en empêcherai pas si c''est ce que vous préférez.'),
(97171,'Vous voilà de retour ! Avez-vous fait votre choix ? Ces chevaux sont parmi les meilleurs de ce côté des royaumes de l''Est.$B$BVous ne trouverez pas de destrier plus courageux.'),
(97173,'Les focalisateurs de sorts peuvent nous en apprendre beaucoup sur la nature de la magie canalisée à travers eux. La magie laisse toujours une sorte d''« empreinte » persistante, pour ainsi dire.'),
(97175,'Salut à toi, $c. Danitha m''a fait savoir que tu cherches un de mes encensoirs d''exorcisme spéciaux. Un petit don ira à une bonne œuvre ici. Les bouches à nourrir et les vêtements à raccommoder, ça manque pas, tu peux me croire.'),
(97176,'Vous voilà donc de retour, $n. Votre travail à Val-Terreur est-il terminé ?'),
(97177,'Bon retour, $n. Avez-vous obtenu l''encensoir d''exorcisme ?'),
(97183,'Je l''avoue, je suis quelque peu surpris de vous voir revenir ici avec le caparaçon béni. Les esprits équins qui patronnent les paladins vivants depuis des années ont généralement les $R en horreur. Sans les circonstances dans lesquelles vous avez rencontré la bête, elle vous aurait certainement $grejeté:rejetée; entièrement. Heureusement pour nous, la vengeance et le châtiment sont aussi des vertus que ces esprits comprennent bien.$B$BQue le Flétrisseur se soit montré aussi utile est... eh bien, c''est surprenant. Mais par ici, on prend les victoires comme elles viennent.'),
(97196,'Les huranes Tête-de-Mort sont une épine dans notre pied depuis des années, en grande partie à cause des machinations de cette liche maudite.'),
(97197,'L''idée d''un géant colossal entièrement fait de roche en fusion me fascine autant qu''elle me terrifie.'),
(97198,'La magie élémentaire n''est ni bonne ni mauvaise ; elle reflète simplement la volonté de celui qui la canalise. Étudier les outils et les méthodes de ceux qui cherchent à corrompre l''ordre naturel nous aidera à devenir toujours plus efficaces pour combattre de telles forces.'),
(97203,'Une fois que vous saurez monter un cheval squelette, vous pourrez partir en voyage avec votre monture dans le monde entier.

C''est sûrement plus rapide que de courir partout. Mais je ne vous en empêcherai pas si c''est ce que vous préférez.'),
(97220,'Vous voulez remplir une caisse de nos meilleures meules affinées ?'),
(97223,'Les Serres-sanglantes sont connues pour leur ruse et leur vélocité, et font d''excellents compagnons quand on les élève de l''œuf à l''âge adulte.$B$BMalheureusement, les raptors adultes sont très difficiles à dresser, et j''ai essayé plus d''une fois de capturer la matriarche. Mais elle était devenue trop dangereuse ces derniers temps.$B$BJ''espère tout de même préserver son héritage en élevant ses petits comme compagnons ici, à Sen''jin.'),
(97225,'Avez-vous trouvé nos idoles de loa, $n ? Nous devons bientôt reprendre nos rituels.'),
(97234,'Parlez moins fort, je vous prie.'),
(97235,'Je peux forger les anneaux rapidement une fois que j''aurai le métal. Vous avez eu de la chance ?'),
(97237,'Vous avez oublié ce que vous deviez faire à l''instant même où vous avez franchi la porte, hein ? Ça arrive à tout le monde.'),
(97263,'Qu''est-ce que vous avez là ?'),
(97275,'Bon, ensuite... Lotus noir, sauge-argent des montagnes...'),
(97277,'Ce pauvre Goz s''inquiète plus pour son méca-marcheur que pour lui-même. Il dit que si quelqu''un met la main sur ce carnet de mécanicien, il est cuit. Ha ! C''est pour ça que je lui ai dit de laisser son travail à la maison !'),
(97279,'Throm''ka, $c. Gorak m''a dit que je devais vous attendre. Content de vous voir en un seul morceau !$B$BAvez-vous pu rassembler les armes d''entraînement que j''ai demandées ?'),
(97282,'Ça peut surprendre, avec un nom comme lézard-tonnerre, qu''ils lancent des éclairs au lieu de gronder comme le tonnerre.$B$BEh bien, si. Ils lancent des éclairs, je veux dire.$B$BCroyez-moi, c''est une leçon qu''on n''apprend qu''une fois, si on a de la chance.'),
(97288,'Qu''avons-nous là ?'),
(97289,'<L''abomination reste inerte, sans tête pour la contrôler.>'),
(97292,'Pour les crimes d''Othmar contre la Dame noire, le placer sous ce spécimen suintant est le moins qu''il mérite.$B$BEt c''est drôle...'),
(97327,'Avez-vous retrouvé des affaires de mon peuple ?'),
(97328,'Vous avez l''air $gperdu:perdue;. $gÉgaré:Égarée; ?'),
(97329,'Écoutez, je vous aime bien et tout, mais vous planter là nous donne l''air suspect ! Si vous n''avez pas la clé, alors, je sais pas, ALLEZ LA CHERCHER !

S''il vous plaît ?'),
(97331,'Je vous demanderais bien si vous venez livrer quelque chose, mais je ne vois pas de caisse. Quelle affaire nous amène ?'),
(97332,'Vous ne voyez pas que je suis occupé ?'),
(97413,'Vous voilà de retour et je vois dans vos yeux que vous avez beaucoup à me raconter, $n. Occupons-nous d''abord de votre récompense.'),
(97453,'Bonjour, vous avez besoin de fournitures ?'),
(97490,'J''aurais dû payer pour un plus grand terrain.'),
(97530,'Je comprends pourquoi un peu de métal clinquant pourrait distraire un de ces balourds ; tout ce qu''ils fabriquent est médiogre.'),
(97534,'Ne vous en faites pas pour les étiquettes qui disent dangereux ou toxique... Je vais les déchiqueter et ils n''y verront que du feu !'),
(97536,'J''ai collé quelques étiquettes qui disent dangereux et toxique... comme ça, les gens sauront qu''il faut les laisser tranquilles une fois que vous leur aurez trouvé un nouveau foyer dans le désert.'),
(97538,'Vous voilà de retour ! Avez-vous pu trouver les cosses d''herbe-trouble dans le lac Mirkfallon ?$B$BNous, taurens, utilisons ce pigment végétal dans nos peintures depuis des générations, alors toute quantité que vous pourrez rapporter sera appréciée. Il y a bien des façons d''obtenir un pigment rouge, mais je trouve que l''herbe-trouble donne la teinte la plus riche et la plus éclatante de toutes les méthodes que je connais.'),
(97539,'Les résultats sont là, j''ai une bonne et une mauvaise nouvelle pour vous.$B$BOh, excusez-moi.'),
(97583,'<La vase semble vous observer avec intérêt.>'),
(97617,'Alors ?'),
(97663,'Vous avez eu de la chance ?'),
(97821,'Hein ? C''était quoi, ça ?'),
(97884,'Ah, vous voilà de retour. Avez-vous réussi à récupérer le tome de ma famille ? Dans quel état est Clairbois ?

La dernière fois que j''ai vu ma vieille ville, elle était en train d''être réduite en cendres.

J''ai rejoint l''armée de Hurlevent et je suis monté jusqu''ici, en Lordaeron, pour mourir pendant la deuxième guerre ; je n''ai donc jamais eu l''occasion d''y retourner. J''ai entendu parler d''efforts pour reconstruire Clairbois, mais je ne suis pas sûr qu''ils aient jamais abouti.'),
(97903,'Je pourrai vous enseigner une fois que vous aurez acquis un peu de savoir-faire dans votre métier.'),
(97904,'Je pourrai vous enseigner une fois que vous aurez acquis un peu de savoir-faire en tant que $gpêcheur:pêcheuse;.'),
(97914,'Vous sentez la mer, l''ami !$B$B<Baros rit.>$B$BQu''est-ce qui vous amène à Hurlevent ?'),
(97922,'Oui, je peux vous enseigner.'),
(97926,'Vous voilà de retour. Quelles nouvelles de Hurlevent ?'),
(97940,'Oui, je peux vous enseigner.'),
(97958,'Oui, je peux vous enseigner.'),
(97968,'Oui, je peux vous enseigner.'),
(97969,'Oui, je peux vous enseigner.'),
(97971,'Oui, $c. Je peux vous enseigner.'),
(97977,'Ne vous préoccupez pas des plus grands totems que vous pourriez trouver. Je ne saurais pas quoi en faire si vous trouviez un moyen de les rapporter !'),
(97985,'Oh, vous voilà de retour en un seul morceau ! Dommage ; sinon, votre chair et vos organes auraient fait un excellent matériau pour mes bricolages.'),
(98025,'Salutations, $c. En quoi les Sentinelles peuvent-elles vous aider aujourd''hui ? Peut-être venez-vous vous renseigner sur la prime pour Jai''vhanel ?'),
(98028,'Je sens en ma présence quelque chose de bien plus ancien que vous, $R... Que m''avez-vous apporté ?'),
(98042,'Vous semblez $gtroublé:troublée;. Je vous écoute.'),
(98046,'Comment puis-je vous aider ?'),
(98065,'Veuillez exposer votre affaire. J''ai une ville à diriger et un peuple à mener.'),
(98069,'Avez-vous pu récupérer les fournitures que les harpies ont volées ?'),
(98071,'Envie de goûter une nouvelle bière ?'),
(98072,'Ah, $n ! Vous avez ces écailles ?'),
(98093,'Il y aura peut-être bientôt une occasion de descendre sans qu''ils me remarquent...'),
(98094,'Tout est une question de bon moment...'),
(98155,'Avez-vous pu rassembler les peaux ? Rendow a promis de m''aider à les nettoyer et à les tanner pour les envoyer chez nous ! Je sais que mes sœurs seront très contentes.'),
(98189,'Qu''est-ce que vous avez là ? Laissez-moi voir.'),
(98190,'Parlons, $c. Je sens que vous portez en vous quelque chose de la Lumière.'),
(98191,'Que la Lumière soit avec vous, $c. De toute évidence, vous n''êtes pas là pour bavarder ; qu''y a-t-il ?'),
(98192,'Krak besoin plus peaux de mordeurs. Bien toi aider.'),
(98197,'Gardez la tête froide sous les vagues. Il y a plein de sales bestioles là-dessous !'),
(98203,'Toi aller trouver Ti''ik dans sa grotte de larves ?'),
(98208,'Êtes-vous $gallé:allée; à l''épave ? C''est un spectacle bien triste.'),
(98209,'Bienvenue à Auberdine, $C. Comment pouvons-nous vous aider dans vos voyages ?'),
(98216,'La pierre a-t-elle fait quelque chose ?!'),
(98221,'Les guerres se gagnent, et se perdent, grâce à l''information. Vous feriez bien de vous en souvenir.'),
(98233,'Flûte ! J''aurais dû ne pas me laisser entraîner par mes amis. Ils m''ont dit que je n''avais aucune chance d''affronter seul une de ces infâmes vases. Naturellement, dans mon état...

<Jameson s''éclaircit la gorge.>

... de sobriété totale, j''ai trouvé que c''était une bonne idée de leur prouver le contraire.

Visiblement, ça ne s''est pas passé comme je l''imaginais. Ça m''apprendra à me battre et à faire la fête le même soir.'),
(98240,'De passage, $C ?'),
(98245,'Vous avez réussi à arracher ces dents ? Il me les faut entières pour qu''elles ne cassent pas tout de suite sur les écailles.'),
(98248,'Bonjour, $gvoyageur:voyageuse;. Que puis-je faire pour vous ?'),
(98251,'Une fois sorti d''ici, je n''y reviendrai jamais.'),
(98282,'Vous avez eu de la chance ? Je sais que c''est pénible à demander, mais il me faut vraiment une glande entière !'),
(98283,'Les Griffe-pourrie sont descendus de leurs repaires du Loch Modan, désormais fous furieux.$B$BQuel gâchis de ce don qu''est la vie.'),
(98293,'Qu''avez-vous là, $C ?'),
(98298,'Crocs, griffes, gésiers. Pour moi, c''est pareil. Le moyen le plus simple d''étudier quelque chose, c''est de voir ses tripes soi-même.'),
(98300,'Bienvenue à Forgefer, $C. Je suis le roi Magni Barbe-de-bronze, souverain de ces terres.'),
(98310,'Soyez $gprudent:prudente; là-bas. Je soupçonne ces assemblages d''être plus coriaces que le gardien.'),
(98313,'Pardonnez-moi, je suis terriblement, terriblement occupé. Vous aviez besoin de quelque chose ?'),
(98321,'Les wendigos sont de sales bestioles. Heureusement que tous les mineurs sont sortis de l''antre Gris en un seul morceau !'),
(98323,'Ah, vous revenez juste à temps.$B$BQu''est-ce qui ne va pas, $Gmon gars:ma fille; ? On dirait que vous avez vu un fantôme.'),
(98325,'Êtes-vous là pour vous battre ? Pour faire ce qui doit être fait au nom de notre chef de guerre ?'),
(98326,'Il fera chaud à Dun Morogh le jour où j''avouerai à Paxton que j''ai perdu tout son stock à cause d''un wendigo.'),
(98387,'La plupart de ce que vous trouverez aura de toute façon été pillé à Comté-du-Lac. Ça me fera du bien de savoir que notre peuple prospérera pendant que les orcs dépériront.'),
(98389,'Avez-vous libéré les pauvres âmes infortunées prisonnières de cette grotte ?'),
(98392,'Avez-vous arraché les amulettes aux chefs des harpies ?'),
(98396,'Ah, vous voilà de retour. J''espère que vous avez apporté les reliques ?'),
(98403,'<Tallonkai baisse la voix.>$B$BXethorr marche-t-il encore librement ?'),
(98418,'Les démons déshonorent notre culture ancestrale. Ils forcent nos instincts de défense à se révéler sous leur forme la plus primitive. Allons-nous nous perdre dans ce conflit ?'),
(98423,'Qu''avez-vous rapporté des profondeurs, $c ?'),
(98459,'Mettez-y du cœur ! On met les voiles à mon signal !$B$BOh ? Qu''est-ce que vous avez là, $gvoyageur:voyageuse; ?'),
(98461,'Qu''est-ce que c''est que tout ça ?'),
(98476,'Apportez-moi toutes les particules de magie instable que vous rencontrerez au cours de vos voyages. Le tissu même de la réalité semble s''effilocher, et le Cercle terrestre a besoin de davantage de matière brute à étudier.'),
(98477,'Cette perturbation de la magie inquiète beaucoup les anciens du Cercle terrestre. Qui sait ce qui pourrait encore être touché ? Le temps ? La réalité ? Notre compréhension de ces forces est maigre. Ces particules semblent attirées par les pratiquants de la magie les plus puissants, et sont certainement liées à ce changement. Nous espérons en apprendre davantage grâce à elles.$B$BToute aide que vous apporterez vous vaudra la gratitude et l''estime du Cercle terrestre.'),
(98545,'Qu''est-ce que c''est ? Vous dites que c''est Leonid qui vous envoie ? Oh là là, je n''ai pas vu ce vieux soldat bourru depuis que Naxxramas faisait pleuvoir l''enfer sur nos têtes.'),
(98575,'Ah, vous avez reçu mon message. Excellent. Nous, les orcs, avons une longue et tumultueuse histoire avec les entités du Néant, mais à présent nous traçons notre propre voie, maîtres de notre destin. Vous aussi, vous pouvez saisir le pouvoir de façonner l''avenir de votre peuple. Là où nos chefs hésitent, nous sommes prêts à aller de l''avant et à prendre la place qui nous revient. Vous serez $gun personnage éminent:une personnalité éminente; parmi les trolls.'),
(98581,'Ah, vous avez pu lire la rune ? Elle est imprégnée du pouvoir des éléments, dans l''une de nos plus anciennes écritures. Cela montre que vous avez l''étoffe d''$gun chaman:une chamane;.'),
(98815,'Bon retour, $C. Besoin d''huile à cuir pour votre équipement ?'),
(98824,'Jetez un œil à notre galerie, mais je vous en prie, ne touchez pas aux artefacts, sauf si c''est un objet que vous venez offrir à la bibliothèque.'),
(98887,'Quelles nouvelles des îles Sombrelance, $n ?'),
(98891,'Quelles nouvelles des îles Sombrelance, $n ?'),
(98895,'Comment se passe votre campagne dans les îles Sombrelance, $n ?'),
(98899,'Comment se passe votre campagne dans les îles Sombrelance, $n ?'),
(99049,'L''avez-vous trouvée ?'),
(99050,'Vous avez les ingrédients ? Je crains qu''Eralya n''en ait plus pour longtemps.'),
(99051,'J''espère que ces sales serpents ne vous causent pas d''ennuis ?'),
(99073,'<Eralya ne répond plus. Seul un faible souffle gargouillant prouve qu''elle est encore en vie.>'),
(99108,'Rien n''enseigne aussi bien que la pointe de la lame de votre adversaire pointée vers votre cœur.'),
(99152,'Vous avez intérêt à ne pas revenir les mains vides. Il me faut soit les os que j''ai demandés, soit votre corps sur une civière pour confirmer que vous avez au moins tout donné pour les obtenir.'),
(99153,'Vous avez trouvé ce fichu machin ?'),
(99158,'Pourquoi la Lumière vous a-t-elle $gguidé:guidée; ici aujourd''hui ?'),
(99159,'Que la Lumière vous guide dans vos tâches.'),
(99161,'Gare à l''hiver, l''ami.'),
(99162,'De quoi avez-vous besoin ?'),
(99187,'Je vous remercie de votre aide, $ghéros:héroïne;.'),
(99191,'Le Haut ordre accepte actuellement les dons d''étoffe de laine.$B$BUne offrande de soixante étoffes, c''est exactement ce qu''il nous faut en ce moment, et l''Ordre l''appréciera pleinement.$B$BSi vous avez soixante étoffes de laine et que vous êtes $gprêt:prête; à en faire don, je les accepterai volontiers dès maintenant.'),
(99192,'Fournir à nos mages tout ce dont ils ont besoin a sévèrement vidé nos réserves de soie. Nous ne pouvons compter que sur la générosité des citoyens et des héros de passage. Voudriez-vous faire un don ?$B$BUn don aussi généreux que de la soie renforcera sûrement votre réputation auprès de notre ordre ! Si vous avez soixante étoffes de soie, je les accepterai avec gratitude dès maintenant.'),
(99193,'Nos mages sont captivés par l''étude des propriétés de cette étoffe de « tisse-mage », si courante ici sur Azeroth. Si vous pouviez faire un don de soixante étoffes de tisse-mage, ce serait une aubaine des plus bienvenues pour nos études. Une telle générosité serait sûrement remarquée par le Haut ordre, elle aussi !

Si vous avez les soixante étoffes de tisse-mage sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(99194,'$n, merci pour vos précédentes contributions au Haut ordre. Alors que nous travaillons dur pour répondre à la demande d''étoffe de notre peuple, l''étoffe runique vient particulièrement à manquer. Nous espérons sincèrement que vous pourrez nous aider comme vous l''avez fait par le passé !

Si vous le voulez bien, apportez-moi l''étoffe runique dont vous pouvez vous passer. Nous accepterons d''abord un seul don de soixante, et nous verrons ensuite.'),
(99196,'Nous acceptons actuellement les dons d''étoffe de laine. Un don de soixante étoffes de laine vous vaudra toute la reconnaissance d''Orgrimmar pour votre générosité. Nos réserves de laine sont telles qu''il ne nous faudrait que soixante étoffes de votre part en tout ; nous devrions pouvoir en obtenir assez auprès d''autres habitants du royaume pour mener à bien notre collecte.$B$BSi vous avez les soixante étoffes de laine sur vous et que vous êtes $gprêt:prête; à en faire don, je peux les prendre dès maintenant.'),
(99217,'Avez-vous fait votre choix ? Ces kodos portent nos ancêtres à travers les plaines depuis des générations. Ce sont des bêtes robustes et puissantes.$B$BVous ne trouverez pas de monture plus fidèle et plus noble pour vos voyages.'),
(99257,'Je vous assure que je ne cherche pas à saboter l''un de nos seuls moyens de défense. Si un protecteur n''a pas l''air aussi vif et bien nourri que ceux de notre temple, c''est qu''il en est à la centaine d''années qui lui reste à vivre, ou à peu près. Si on y réfléchit, c''est une mise à mort par miséricorde.'),
(99258,'J''ai hâte de voir les résultats de cette expérience. J''ai vu les énergies arcaniques de ce lieu décliner au fil des ans, et je crains que nous soyons désormais plus vulnérables que jamais.'),
(99326,'Vous voilà de retour ! Avez-vous fait votre choix ? Ces chevaux sont parmi les meilleurs de ce côté des royaumes de l''Est.$B$BVous ne trouverez pas de destrier plus courageux.'),
(99411,'Avez-vous trouvé Kyle ?');
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`)
SELECT q.`ID`,'frFR',t.`fr`,0 FROM `quest_request_items` q JOIN `tmp_fr_ri` t ON t.`ID`=q.`ID`
LEFT JOIN `quest_request_items_locale` l ON l.`ID`=q.`ID` AND l.`locale`='frFR' WHERE l.`ID` IS NULL;
UPDATE `quest_request_items_locale` l JOIN `quest_request_items` q ON q.`ID`=l.`ID` JOIN `tmp_fr_ri` t ON t.`ID`=l.`ID`
SET l.`CompletionText`=t.`fr` WHERE l.`locale`='frFR' AND (l.`CompletionText` IS NULL OR l.`CompletionText`='' OR BINARY l.`CompletionText`=BINARY q.`CompletionText`);
DROP TEMPORARY TABLE `tmp_fr_ri`;

DROP TEMPORARY TABLE IF EXISTS `tmp_fr_or`;
CREATE TEMPORARY TABLE `tmp_fr_or` (`ID` INT UNSIGNED NOT NULL PRIMARY KEY, `fr` MEDIUMTEXT NOT NULL) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `tmp_fr_or` (`ID`,`fr`) VALUES
(247,'$n, vous avez tué les trois bêtes de la chasse d''Orneval. Vous m''avez apporté des preuves suffisantes de leur mort ; votre force et votre ténacité ne font aucun doute. Le sang d''$gun chasseur:une chasseresse; coule dans vos veines, et vous méritez des éloges !$B$BJe vous en prie, acceptez cette babiole en signe de félicitations pour les puissants exploits que vous avez accomplis aujourd''hui en Orneval pour la Horde. Que vos ancêtres veillent sur vous !'),
(254,'Vous creusez dans la terre meuble qui recouvre la tombe... et trouvez les restes d''un cercueil.$B$BÀ l''intérieur du cercueil, vous sentez vibrer le raclement de doigts griffus et le grincement de dents pourries...$B$BAllez-vous ouvrir le cercueil et récupérer le cœur de l''Embaumeur ?'),
(403,'Le tonneau de bière est gardé par JArve Tonnebière. Tant qu''il est dans le sous sol, aucun tonneau ne peut être approché.'),
(431,'Vous prenez une des bougies et la rangez dans votre sac.'),
(614,'Vous l''avez trouvé ! Oh, quel beau jour ! Merci, $n. Récupérer mon coffre apaise un peu le feu qui brûle en moi.$b$bMais ma vengeance n''est pas complète...'),
(615,'Salut, salut, $n. Le capitaine m''a dit que vous partiez à la poursuite de Negolash, hein ?'),
(618,'Vous avez récupéré mon coutelas sur Negolash ! Je n''en reviens pas de ma chance, $n ! Vous rencontrer a tourné la chance en ma faveur, aucun doute là-dessus !$B$BMerci ! Et si un jour j''ai un nouveau navire et que vous voulez parcourir les mers, vous serez mon $ginvité:invitée; d''honneur.'),
(620,'Vous avez récupéré mon écharpe ? Alors... vous avez dû tuer Mok''rash, le géant des mers ! Hourra !$B$BJe suis content que ce scélérat galeux soit mort ; Mok''rash était l''un des trois géants des mers qui ont fracassé mes navires et tué mon équipage.$B$BTrois fois.$B$BVous êtes $gun:une; $c de valeur, $n.'),
(787,'Encore une des recrues d''Eitrigg, hein ?$B$BNous sommes dans un bien triste état si c''est le mieux que la Horde puisse produire. Peu importe. Le temps que nous vous jugions $gprêt:prête; à quitter la vallée, vous serez $gun fier guerrier:une fière guerrière; de la Horde.'),
(909,'Ça... c''est toute une trouvaille, $n.$b$bVous dites que vous l''avez obtenu du baron Aquanis à Brassenoire ? On pense depuis longtemps que le baron Aquanis est une puissance élémentaire corrompue ; ce globe prouvera ce qui l''a corrompu exactement. Ce ne serait pas une surprise que ce soit le Marteau du crépuscule, mais nos études montreront aussi comment ils s''y sont pris.$b$bVous avez bien fait de me l''apporter. Je vous en prie, prenez ceci, avec les salutations les plus chaleureuses du Cercle terrestre.'),
(926,'Ces pierres sont imprégnées d''énergie magique, mais volontairement imparfaites. Elles sont très instables et, une fois retirées de la table, elles se consumeront rapidement.'),
(934,'Être en présence de l''Arbre-Oracle... c''est presque sentir la sagesse prendre forme. Laissez-moi poursuivre le récit...$B$BUne fois Teldrassil grandi, l''archidruide alla trouver les dragons pour obtenir leurs bénédictions, comme les dragons l''avaient fait pour Nordrassil dans les temps anciens. Mais Nozdormu, seigneur du Temps, refusa de lui donner sa bénédiction, reprochant au druide son arrogance. D''accord avec Nozdormu, Alexstrasza refusa elle aussi Forteramure et, sans sa bénédiction, la croissance de Teldrassil a été imparfaite et imprévisible...'),
(960,'Je médite sur votre tâche, $n. Je médite sur les raisons de la présence du Marteau du crépuscule et des nagas ici.$B$BQuand vous serez $gprêt:prête;, utilisez la fiole de divination pour créer un bol de divination. Ensuite, contactez-moi par le bol.$B$BSi vous avez perdu votre fiole de divination, en voici une autre.'),
(961,'La découverte de cultistes du Marteau du crépuscule est troublante. Je dois méditer sur leurs intentions...$B$BQuand vous aurez plus d''informations, parlez-moi par un bol de divination. S''il vous faut une fiole de divination pour créer un bol, alors... en voici une autre.'),
(972,'Prenez le sapta d''eau et trouvez le bassin d''eau corrompue de la forêt des Pins-Argentés, $n. J''ai une grande confiance en vos capacités.'),
(1127,'Ah, très bien ! Voici votre paie.$B$BEt voici un petit quelque chose en plus... pour votre discrétion.'),
(1185,'Hé, c''est encore vous ! Enfin, je veux dire vous, le vous qui est $n ! Oui, ce vous-là !$B$BAttendez, je recommence !$B$BCet objet que vous avez trouvé en Silithus, c''était en fait un livre. Un journal écrit dans un dialecte très ancien de ce que nous appelons aujourd''hui la langue darnassienne. Ça va prendre du temps, mais je vais l''étudier très minutieusement. Je pensais que vous deviez savoir que ce que vous avez trouvé avait une valeur immense pour le Cercle.$B$BLa mère de la tanière est tout excitée et tout !'),
(1191,'Allons-y !'),
(1271,'Mon neveu m''a dit que vous l''aviez aidé dans ses recherches à Âprefange, et que vous aviez tiré son associé d''un mauvais pas. Eh bien, nous les Stern, on se serre les coudes et on n''oublie pas nos amis !$B$BAlors lavez-vous les mains, $n, parce qu''on va faire une fête en votre honneur !'),
(1559,'Alors vous êtes $gingénieur:ingénieure;, hein ? Eh bien, pour m''avoir aidé à obtenir ces perles, voici la recette des bombes éclairantes.$B$BBonne chance, et essayez de ne pas vous aveugler !'),
(1641,'Ici, à Hurlevent, j''ai pour tâche de guider les paladins sur la voie d''une plus grande vertu, tandis qu''ils se consacrent à la Lumière et défendent Azeroth contre le Fléau et d''autres menaces.$B$BLe moment est venu pour vous de faire le premier pas vers la vraie vertu. Si vous l''acceptez, je vous donnerai un Livre de divinité. En l''étudiant, vous apprendrez un peu sur la Lumière et sur ce que l''on attend de vous. Si vous le comprenez et en êtes $gcapable:capable;, vous parviendrez à acquérir de plus grandes capacités.'),
(1645,'Ravi de vous rencontrer, $n. J''ai pour tâche de guider les paladins sur la voie d''une plus grande vertu, tandis qu''ils se consacrent à la Lumière et défendent Azeroth contre le Fléau et d''autres menaces.$B$BLe moment est venu pour vous de faire le premier pas vers la vraie vertu. Si vous l''acceptez, je vous donnerai un Livre de divinité. En l''étudiant, vous apprendrez un peu sur la Lumière et sur ce que l''on attend de vous. Si vous le comprenez et en êtes $gcapable:capable;, vous parviendrez à acquérir de plus grandes capacités.'),
(1682,'Voici quelques armes, tout juste sorties de l''enclume et forgées avec le nouveau minerai ombreux que vous m''avez apporté !$B$BJe vous en prie, $n, faites votre choix !'),
(1693,'$n, j''ai forgé ces armes avec l''élunite que vous m''avez apportée. Je vous en prie, prenez celle qui vous convient le mieux.$B$BEt je dois vous remercier. Travailler l''élunite est à la fois un honneur et un plaisir.'),
(1706,'J''ai du mal à y croire ! La technique de Furen a fonctionné, et cette armure devrait résister à des contraintes énormes.$b$bTenez, $n. Et merci. Je n''aurais pas cru à la découverte de Furen si vous n''aviez pas rassemblé les matériaux dont j''avais besoin pour la tester moi-même.'),
(1709,'Voici votre armure, $n. Le procédé de Furen a marché à merveille ! Parfaitement ! Merveilleusement, vraiment !$B$BVous pourriez faire passer un engin de siège dessus, elle reprendrait aussitôt sa forme !'),
(1711,'J''ai terminé votre pièce d''armure, et j''en suis très satisfait. Les nouvelles techniques de Furen se sont parfaitement mariées aux miennes et je suis sûr que cette armure se révélera très résistante.$B$BMerci, $n. Puisse-t-elle vous servir dans vos batailles futures.'),
(1782,'Voici votre armure, $n. Elle résistera aux assauts les plus violents, ou je ne m''appelle pas Furen Longuebarbe !$B$BEt je dois vous remercier. J''ai beaucoup appris en travaillant les matériaux$Bque vous m''avez apportés. Je pense que je ferai une autre découverte un jour !$B$BJe vais envoyer ce que j''ai appris aux autres$Bforgerons de l''Alliance.$B$BJe leur dirai que vous m''avez beaucoup aidé, et ils voudront peut-être vous rendre la pareille.'),
(1789,'Faites vite, $n, plus d''une vie est en jeu si vous échouez.$B$BSi pour une raison ou une autre vous ne parvenez pas à aider Muiredon et Narm, revenez me voir et je vous donnerai un autre symbole de vie pour vos voyages.$B$BNe prenez pas mon aide pour de la simple charité : vous devez prouver votre valeur comme $gtout autre:toute autre; $C, et des échecs répétés pourraient vous être reprochés plus tard.'),
(1790,'Faites vite, $n, plus d''une vie est en jeu si vous échouez.$B$BSi pour une raison ou une autre vous ne parvenez pas à aider Gazin et Henze, revenez me voir et je vous donnerai un autre symbole de vie pour vos voyages.$B$BNe prenez pas mon aide pour de la simple charité : vous devez prouver votre valeur comme $gtout autre:toute autre; $C, et des échecs répétés pourraient vous être reprochés plus tard.'),
(1792,'J''ai le cœur de tourbillon et je suis prêt à le placer dans le réceptacle de votre choix.$B$BChoisissez votre arme, $n, et sachez que sa puissance est celle de Cyclonien.'),
(1793,'Il est prouvé que la Lumière est avec vous, $n, mais les temps deviennent plus dangereux, et il est important de savoir quelle force se cache sous la chair. Quand les démons, les dragons ou tout autre mal poseront le pied sur vos terres, votre courage sera mis à l''épreuve. Serez-vous $gassez fort:assez forte; ?$B$BLa bravoure, quelle que soit la situation, fait autant partie de la condition de paladin que la Lumière, votre armure et votre arme. Protéger les faibles et ne pas perdre la foi sont deux autres leçons que vous devez maîtriser pendant vos études à la cathédrale de la Lumière.'),
(1794,'Il est prouvé que la Lumière est avec vous, $n, mais les temps deviennent plus dangereux, et il est important de savoir quelle force se cache sous la chair. Quand les démons, les dragons ou tout autre mal poseront le pied sur vos terres, votre courage sera mis à l''épreuve. Serez-vous $gassez fort:assez forte; ?$b$bLa bravoure, quelle que soit la situation, fait autant partie de la condition de paladin que la Lumière, votre armure et votre arme. Protéger les faibles et ne pas perdre la foi sont deux autres leçons que vous devez maîtriser pendant vos études à la cathédrale de la Lumière.'),
(1822,'Je garderai trois des armes que vous m''avez rapportées, en souvenir de ma douleur et de ma perte. Mais je vous en prie, $n, choisissez votre préférée parmi ces objets de famille et gardez-la.$B$BPuisse-t-elle mieux vous servir qu''elle n''a servi ses anciens propriétaires maudits.'),
(1843,'Merci, $n. Ces gantelets sont mon plus beau travail. Prenez-les. En les portant, vous nous honorez, moi et mes ancêtres.'),
(1845,'Je vous donne ce heaume.$B$BDe grands exploits vous ont $gmené:menée; jusqu''à moi, $n, et si la Terre-mère le veut... de plus grands exploits encore vous attendent.'),
(1847,'Voici vos jambières, $n. Dites-moi si elles vous vont ou s''il faut des retouches. Je cherche à satisfaire ! Enfin, avant.$B$BCes temps-ci, mon métier ne m''intéresse plus guère. Mais c''est toujours mieux que d''être un serviteur décérébré du Fléau !$B$BJe suppose.'),
(1848,'Je suis sûr que vous avez enduré bien des épreuves et versé beaucoup de sang pour accomplir ma tâche, $n. Voici le fruit de votre labeur.$B$BPortez-le bien, et puissiez-vous revenir un jour me raconter les services qu''il vous a rendus.'),
(1941,'Voici votre robe. C''est l''une des plus réussies que j''aie faites ! Portez-la avec fierté et, quand on vous demandera... dites que vous l''avez achetée chez les Habilleurs Larson !'),
(1942,'Votre vêtement est prêt ! Et cette soie que vous avez récoltée était si belle... ça ne vous dérange pas que je l''aie faite un peu courte pour garder un peu de soie pour moi, hein ?$B$BJe plaisante. Il vous ira à merveille, et il sera parfait aussi bien pour l''aventure que pour les dîners officiels. Profitez-en !'),
(1946,'Voici votre dentelle du Néant, $n. Elle est à la fois confortable et solide, et elle renferme la magie de la chevelure des sœurs rieuses.$B$BProfitez-en et, si elle vous plaît, dites-le à Deino. C''est une mage dont je tiens à rester dans les bonnes grâces...'),
(1958,'Vous pouvez être $gfier:fière; de vous, $n. Bien des mages sont tombés face aux créatures que vous avez affrontées.$B$BL''orbe céleste est prêt. Ou, si vous préférez, je peux le monter au sommet d''un bâton. C''est à vous de voir. Je préfère l''orbe, mais qui suis-je pour juger ?'),
(1962,'Voici votre robe, $n. Portez-la bien.'),
(2358,'Refuser l''artefact à Ravenholdt, ce serait nier sa propre existence. Bien joué, $gvoleur:voleuse;. Vous pourriez bien marcher un jour parmi les assassins de Ravenholdt.$B$BJeune voleur, lors de mes aventures à Sombrivage, j''ai découvert un thé qui redonne de l''énergie au combat. Il m''a bien servi au fil des ans et je vous transmets maintenant le secret de ce thé de chardon. Buvez-en quand vous êtes $gfatigué:fatiguée;, $n, et combattez de nouveau avec vigueur !'),
(2361,'Je vous donne volontiers ce collier, $gpuissant:puissante; $C. Vous m''avez rendu un service inestimable, et je vous en remercie. Portez-le avec fierté, et n''oubliez pas de dire bien fort et à plusieurs reprises qui l''a fabriqué pour vous !$B$BEt si vous pouviez ajouter qu''il n''est vraiment pas maudit, ce serait parfait.'),
(2399,'Les frondes que Denalan a plantées dans son jardin ont germé et poussé. Elles frémissent, impatientes d''être cueillies...'),
(2952,'Aussi vite qu''il a démarré, le Brille-o-Matic 5200 s''arrête net. La machine émet un simple « ding », et sa bouche s''ouvre en spirale vers le haut. À l''intérieur du Brille-o-Matic 5200 se trouve une petite boîte entourée d''un petit nœud. La machine semble emballer l''objet après l''avoir débarrassé de sa crasse. Même si elle n''a pas marché, au moins l''objet est maintenant dans une jolie boîte.$B$BEnfin, il n''y a qu''un moyen de savoir si elle l''a nettoyé ou non...'),
(2986,'The wind approaches you quickly from the horizon; the earth is steady beneath your feet; and your spirit is already warmed by fire--I would say it is time for you to learn about the purity of water.$B$BYour path has led you this far, and your spirit will give you the strength to carry on even further. But the first step is yours to take.'),
(3421,'Je vais vous ramener au camp de Sanath.$B$BNe faites pas attention à ses mauvaises manières : il est grossier avec tout le monde sauf avec le maître. Peut-être retiendra-t-il la leçon un jour.'),
(3483,'Ah, un autre pistolet éclairant, hein ? Ça, je peux faire.$B$BEt n''oubliez pas : pointe sud d''Azshara. C''est une toute petite île qui a été transformée en aire d''atterrissage. Impossible de la manquer si vous êtes au bon endroit.'),
(3503,'Il fut un temps où je pouvais demander tout ce que je voulais à ceux qui cherchaient mon maître. Mais maintenant, il vous suffit de demander et je vous envoie à lui.$b$bCela me contrarie, mais je ne discute pas ses ordres. Je ne peux que m''amuser à me moquer de vos vêtements ridicules ou de votre air pitoyable. Même ça m''ennuie...$b$bMême ce bavardage m''ennuie ! Voulez-vous voir mon maître, oui ou non ?'),
(3567,'Vous aimeriez voir la vue du haut d''un des colosses jumeaux ? Je peux vous y envoyer, $r.$B$BMais réfléchissez à la façon dont vous redescendrez. C''est un aller simple.'),
(3570,'Je n''aurais jamais cru que l''élixir agirait aussi vite. Merci, $n. Je vais me mettre tout de suite au travail sur le reste de ces échantillons. Je suis sûr qu''ils pourront bientôt servir à Dame Sylvanas et aux Réprouvés.'),
(3721,'Vous avez récupéré trois de mes robots à tête chercheuse OOX ! Vous êtes $gallé:allée; bien au-delà de ce qu''il fallait, alors je vais vous donner quelque chose de spécial pour toute votre aide. C''est une version miniature du robot même que vous avez appris à connaître et à aimer, l''OOX !$B$BNormalement, je ne laisserais personne avoir un appareil potentiellement aussi mortel, mais vous m''avez vraiment aidé. Et puis, les mécanismes de combat et la logique de guidage de celui-ci ont été désactivés.$B$BÀ part ça, c''est un vrai OOX, sapristi !'),
(4605,'Aussi vite qu''il a démarré, le Brille-o-Matic 5200 s''arrête net. La machine émet un simple « ding », et sa bouche s''ouvre en spirale vers le haut. À l''intérieur du Brille-o-Matic 5200 se trouve une petite boîte entourée d''un petit nœud. La machine semble emballer l''objet après l''avoir débarrassé de sa crasse. Même si elle n''a pas marché, au moins l''objet est maintenant dans une jolie boîte.$B$BEnfin, il n''y a qu''un moyen de savoir si elle l''a nettoyé ou non...'),
(4606,'Aussi vite qu''il a démarré, le Brille-o-Matic 5200 s''arrête net. La machine émet un simple « ding », et sa bouche s''ouvre en spirale vers le haut. À l''intérieur du Brille-o-Matic 5200 se trouve une petite boîte entourée d''un petit nœud. La machine semble emballer l''objet après l''avoir débarrassé de sa crasse. Même si elle n''a pas marché, au moins l''objet est maintenant dans une jolie boîte.$B$BEnfin, il n''y a qu''un moyen de savoir si elle l''a nettoyé ou non...'),
(4785,'Tenez, $n. Et dites bonjour à Menara de notre part.$B$BNous attendons de grandes choses de vous. Peut-être que quand la Légion tombera à genoux, votre nom sera prononcé à voix haute pour louer votre puissance. J''ai hâte !'),
(5058,'Un journal aux pages jaunies est ouvert à la dernière entrée :$B$B« Je ne sais pas ce qui va se passer maintenant que Harold s''est transformé. Il m''a fallu toutes mes forces pour le traîner dans le seul endroit que j''ai trouvé qui puisse l''enfermer solidement et le retenir. J''ai caché la clé sur moi, et je prie pour que ça marche...$B$BJ''espère pouvoir sortir d''ici, mais il me faut de l''argent pour ça. Je crois que toutes nos affaires sont dans l''armoire... et maintenant que j''y pense, ce n''est pas Harold qui garde la clé sur lui ?$B$BJe vais y réfléchir à tête reposée, je suis mort de fatigue. »'),
(5067,'J''ai rarement vu des mortels accomplir des tâches plus improbables. Savourez la gloire de mon œuvre ! Récoltez-en les fruits !'),
(5125,'$n, je suis en train de mourir... mais mon âme est sauvée. Pour cela, je vous dois plus que les mots ne peuvent le dire. Je vous en prie, prenez ceci... et continuez le combat, $gbrave:brave; $c !'),
(5237,'$n, votre réingénierie réussie des chaudrons est une formidable victoire pour nous !$B$B<Le commandant s''éclaircit la gorge et se met à clamer bien fort.>$B$BQue tous ceux qui sont en ma présence l''entendent : pour services rendus au royaume de Hurlevent et à l''Alliance bien au-delà de ce que le devoir exigeait, face à une adversité écrasante et à des dangers incroyables, devrais-je ajouter, je remets ceci à $n et lui exprime notre éternelle gratitude en tant que $gvéritable héros:véritable héroïne; de l''Alliance. Santé, dis-je !'),
(5238,'$n, votre réingénierie réussie des chaudrons est une formidable victoire pour nous !$B$B<Le grand exécuteur s''éclaircit la gorge et se met à clamer bien fort.>$B$BQue tous ceux qui sont en ma présence l''entendent : pour services rendus aux Réprouvés et à toute la Horde bien au-delà de ce qu''on attendait, face à une adversité écrasante et à des dangers incroyables, devrais-je ajouter, je remets ceci à $n et lui exprime notre éternelle gratitude en tant que $gvéritable héros:véritable héroïne; de la Horde. Hourra !'),
(5401,'Tous ceux qui combattent le mal au nom de l''Aube d''argent doivent porter notre commission. Elle vous donnera le droit de réclamer les récompenses que proposent nos intendants.$B$BTant que vous serez sous commission, vous pourrez obtenir des pierres du Fléau sur les membres du Fléau que vous tuez ; ce sont des insignes qu''ils portent parfois. Procurez-vous ces insignes et apportez-les-moi. Pour chaque lot que vous remettrez, vous recevrez notre marque d''héroïsme : le jeton de bravoure de l''Aube d''argent.$B$BAccomplissez votre destinée, $c : rejoignez le combat dès aujourd''hui !'),
(5405,'Tous ceux qui combattent le mal au nom de l''Aube d''argent doivent porter notre commission. Elle vous donnera le droit de réclamer les récompenses que proposent nos intendants.$B$BTant que vous serez sous commission, vous pourrez obtenir des pierres du Fléau sur les membres du Fléau que vous tuez ; ce sont des insignes qu''ils portent parfois. Procurez-vous ces insignes et apportez-les-moi. Pour chaque lot que vous remettrez, vous recevrez notre marque d''héroïsme : le jeton de bravoure de l''Aube d''argent.$B$BAccomplissez votre destinée, $c : rejoignez le combat dès aujourd''hui !'),
(5503,'Tous ceux qui combattent le mal au nom de l''Aube d''argent doivent porter notre commission. Elle vous donnera le droit de réclamer les récompenses que proposent nos intendants.$B$BTant que vous serez sous commission, vous pourrez obtenir des pierres du Fléau sur les membres du Fléau que vous tuez ; ce sont des insignes qu''ils portent parfois. Procurez-vous ces insignes et apportez-les-moi. Pour chaque lot que vous remettrez, vous recevrez notre marque d''héroïsme : le jeton de bravoure de l''Aube d''argent.$B$BAccomplissez votre destinée, $C : rejoignez le combat dès aujourd''hui !'),
(5505,'Eh bien, la voici, $n : la clé squelette achevée. Je suis aussi sûr qu''on peut l''être que cette clé vous permettra d''entrer dans l''enceinte de la Scholomance. Mais il n''y a qu''un moyen d''être absolument certain qu''elle fonctionne. Ne perdez pas de temps à l''essayer, voilà ce que je dis.$B$BBonne chance, $gpuissant héros:puissante héroïne;. Puissiez-vous continuer à apporter la lumière dans les ténèbres !'),
(5511,'Eh bien, la voici, $n : la clé squelette achevée. Je suis aussi sûr qu''on peut l''être que cette clé vous permettra d''entrer dans l''enceinte de la Scholomance. Mais il n''y a qu''un moyen d''être absolument certain qu''elle fonctionne. Ne perdez pas de temps à l''essayer, voilà ce que je dis.$B$BBonne chance, $gpuissant héros:puissante héroïne;. Puissent vos victoires continuer à vous apporter gloire et puissance tandis que vous ravagez la Scholomance !'),
(5528,'Toi grand chef maintenant, alors toi avoir échantillon gratuit de mes meilleurs breuvages ! Ces boissons te rendent plus fort ET te donnent bonne ivresse ! C''est les bonnes, chef... tu goûtes et tu dis à Kreeg toi-même !'),
(5627,'Vous vous êtes $gmontré:montrée; digne de l''attention d''Élune, $n. Si vous vous sentez $gprêt:prête;, j''aimerais beaucoup vous enseigner l''un de ses sorts propres à notre peuple.'),
(5632,'Merveilleux, vous êtes $grevenu:revenue; chez vous, $n. Tyrande et moi sommes toujours heureuses de voir ceux que nous avons formés partir dans le monde et nous revenir sains et saufs. Comment allez-vous ? Élune bénit-elle toujours vos voyages ? Peut-être qu''après avoir parlé de l''affaire qui nous occupe, vous pourrez m''en dire plus sur vos voyages.'),
(5633,'Merveilleux, vous êtes $grevenu:revenue; chez vous, $n. Tyrande et moi sommes toujours heureuses de voir ceux que nous avons formés partir dans le monde et nous revenir sains et saufs. Comment allez-vous ? Élune bénit-elle toujours vos voyages ? Peut-être qu''après avoir parlé de l''affaire qui nous occupe, vous pourrez m''en dire plus sur vos voyages.'),
(5641,'Vous avez l''étoffe d''$gun grand:une grande; $C, $n. Continuez comme ça !$B$BVous avez déjà montré que vous êtes $gprêt:prête; au combat. Il est peut-être temps qu''on vous apprenne un petit quelque chose de plus.'),
(5652,'Tu ferais bien de tenir compte de cette leçon, $gjeune:jeune;. Le Maléfice de faiblesse te sera d''un grand secours au combat. Plus tard, j''aurai des épreuves pour te faire progresser et prouver ta valeur à la tribu.'),
(5655,'Tu ferais bien de tenir compte de cette leçon, $gjeune:jeune;. Le Maléfice de faiblesse te sera d''un grand secours au combat. Plus tard, j''aurai des épreuves pour te faire progresser et prouver ta valeur à la tribu.'),
(5656,'Tu ferais bien de tenir compte de cette leçon, $gjeune:jeune;. Le Maléfice de faiblesse te sera d''un grand secours au combat. Plus tard, j''aurai des épreuves pour te faire progresser et prouver ta valeur à la tribu.'),
(5658,'Ah, $gjeune:jeune; $c, je suis content que tu sois $grevenu:revenue; ici. Je voudrais t''enseigner une leçon que tu ferais bien de ne pas oublier. Es-tu $gprêt:prête; ?'),
(5659,'Ah, bien, un autre est arrivé. Le temps n''a peut-être pas d''importance pour moi, mais pour vous, il est essentiel. Vous avez beaucoup à apprendre et j''ai beaucoup à vous enseigner. Vous devez simplement prouver votre valeur. Faites-le, et vous serez grandement $grécompensé:récompensée;.'),
(5672,'En vous consacrant à Élune et à notre peuple, vous avez atteint un état que tous ne peuvent pas atteindre. La tradition veut qu''on vous enseigne alors des capacités encore plus grandes pour votre dévotion. Acceptez-vous ?'),
(5676,'Nous avons dû apprendre certaines magies pour nous protéger de ce qu''on appelle couramment notre plus grand ennemi : l''arcane.$B$BJe voudrais vous enseigner un sort qui vous aidera à vous défendre, vous et vos compagnons, contre ceux qui manient un tel pouvoir.'),
(5679,'Je vous enseignerai la Peste dévorante si vous vous sentez $gprêt:prête;, $n. C''est un sort d''une puissance non négligeable, qui vous aidera dans vos prochains combats. Entraînez-vous avec : il y aura des épreuves plus tard.'),
(5680,'Vos rites viendront bien assez tôt. Pour l''instant, je vous enseigne un sort qui vous sera très utile quand vous combattrez vos ennemis.'),
(6131,'Nous souffrons beaucoup des événements passés. Merci pour ce que vous avez fait pour aider à protéger les Grumegueules.'),
(6221,'Je sens que vous avez remporté la victoire. La victoire... un mot bien creux vu ce qu''il a fallu faire. Quoi qu''il en soit, vous vous êtes $gmontré:montrée; digne de notre confiance.$B$BIl faudra peut-être un certain temps avant que les Grumegueules vous accueillent sans hostilité dans le Repaire. Mais votre persévérance dissipera tous les soupçons que mes frères pourraient avoir à votre égard. Tant que vous ne nous trahirez jamais et ne lèverez pas les armes contre nous, nous trouverons un terrain d''entente.'),
(6241,'Merci pour ce que vous avez fait. Je vous en prie, continuez à nous aider, $n. Nous avons très peu d''alliés sur qui compter.'),
(6383,'Trois créatures légendaires composent la chasse d''Orneval ; vous pouvez les traquer et mesurer vos forces à leur ruse et à leur puissance. Ce faisant, vous apprendrez, je l''espère, quelque chose sur vous-même. Ces créatures sont : l''ours Ursangous, le sabre-de-nuit Shadumbra et l''hippogriffe Serre-pointue.$B$BLes créatures de la chasse d''Orneval sont puissantes, et vous pourriez avoir besoin d''aide pour les abattre. Si vous en venez à bout, rapportez-moi la preuve de votre exploit.'),
(6606,'Ah, alors c''est Harlo qui t''envoie ? Bon, alors, qui t''es, toi ? J''suppose que tu veux mon aide ?'),
(6846,'Ah, les ordres ! Ils disent que je dois attaquer à volonté, et ma volonté dit... maintenant !'),
(7361,'$n, ce n''est qu''un parmi des milliers. Du bon travail tout de même.'),
(7362,'Ouais, c''est bien du gnome. Bien joué, $R, mais il reste du travail.'),
(7363,'Ce serait plus simple s''ils acceptaient leur maladie et se laissaient aller à votre toucher guérisseur. Ce serait sans doute aussi moins amusant. Continuez ! Nous les guérirons, d''une manière ou d''une autre.'),
(7364,'*Dirk jette le sabot sur un tas derrière lui.*'),
(7365,'Merci, $n. L''air est un peu plus pur.'),
(7366,'Loué soit Benedictus ! Encore une âme perdue, bientôt sauvée par les flammes blanches et ardentes de la Lumière !$B$BVa, ô $gsoldat:soldate; de la Lumière ! D''autres doivent être sauvés !'),
(7382,'Bien joué, $n. Même la magie la plus puissante ne pourrait plus ranimer Korrak. Vous avez éliminé une menace majeure de la vallée d''Alterac, $gsoldat:soldate;.'),
(7401,'Vous avez maintenant le droit de décimer les nains par douzaines, $C !$B$B<Yazra fixe le lointain un instant.>$B$BOn n''oublie jamais son premier désépinage...'),
(7402,'Bien, $n. J''attends les petites souris.'),
(7421,'$n, ce n''est qu''un parmi des milliers. Du bon travail tout de même.'),
(7422,'Ouais, c''est bien du gnome. Bien joué, $R, mais il reste du travail.'),
(7423,'Ce serait plus simple s''ils acceptaient leur maladie et se laissaient aller à votre toucher guérisseur. Ce serait sans doute aussi moins amusant. Continuez ! Nous les guérirons, d''une manière ou d''une autre.'),
(7424,'*Dirk jette le sabot sur un tas derrière lui.*'),
(7425,'Merci, $n. L''air est un peu plus pur.'),
(7426,'Loué soit Benedictus ! Encore une âme perdue, bientôt sauvée par les flammes blanches et ardentes de la Lumière !$B$BVa, ô $gsoldat:soldate; de la Lumière ! D''autres doivent être sauvés !'),
(7427,'Vous avez maintenant le droit de décimer les nains par douzaines, $C !$B$B<Yazra fixe le lointain un instant.>$B$BOn n''oublie jamais son premier désépinage...'),
(7428,'Bien, $n. J''attends les petites souris.'),
(7462,'Vous ouvrez le coffre et trouvez...'),
(7487,'Passez par l''ouverture à ma droite et vous vous retrouverez dans le Cœur du Magma.'),
(7493,'$gUn tueur:Une tueuse; de dragons et $gun travailleur:une travailleuse; du cuir chevronné ? Vous ne cessez de m''étonner, $ghéros:héroïne;. Je suis humble devant vous.$B$BAcceptez, je vous prie, ce que je vais vous enseigner. Ce savoir vous sera inestimable si vous devez détruire ce qui reste du Vol noir.$B$BConfectionnez la cape à partir des écailles de la mère de la couvée. Elle vous protégera, vous et vos alliés, du souffle incendiaire du seigneur de Rochenoire... Nefarian.'),
(7497,'$gUn tueur:Une tueuse; de dragons et $gun travailleur:une travailleuse; du cuir chevronné ? Vous ne cessez de m''étonner, $ghéros:héroïne;. Je suis humble devant vous.$B$BAcceptez, je vous prie, ce que je vais vous enseigner. Ce savoir vous sera inestimable si vous devez détruire ce qui reste du Vol noir.$B$BConfectionnez la cape à partir des écailles de la mère de la couvée. Elle vous protégera, vous et vos alliés, du souffle incendiaire du seigneur de Rochenoire... Nefarian.'),
(7541,'Il faudra du temps à nos érudits pour étudier le pendentif que vous nous avez apporté. Mais pour vos services rendus à la Horde, j''aimerais vous offrir un petit présent.$B$BMerci, $n. Vos actes vous honorent, et nous honorent.'),
(7621,'$GPrêtre:Prêtresse;, vous allez subir une rigoureuse série d''épreuves qui mettront toutes vos capacités à l''épreuve.$B$BJe vous suggère d''écouter l''histoire que j''ai à raconter.$B$BAttention, vous devez accomplir cette tâche $gseul:seule;. Il est recommandé que vos alliés restent à distance. Toute intervention extérieure entraînera un châtiment des plus sévères.$B$BLe destin vous a $gconduit:conduite; ici, vous et vous $gseul:seule;. Combattez avec honneur. Maîtrisez la Lumière.'),
(7652,'Bon, mon pote, j''ai une affaire en or pour toi.$B$BJe cherche à me débarrasser de ces recettes d''armure de plaques impériale, et il me faut quelqu''un prêt à prendre ce fardeau. Tout ce que je veux en échange, c''est quelques barres de thorium. Ça te va ?'),
(7660,'Si vous m''amenez votre vieux loup rapide, je vous l''échangerai contre un de la nouvelle meute. Le nouveau loup sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les loups rapides que nous avons déjà dans l''enclos pour voir à quoi il ressemblera.'),
(7661,'Si vous m''amenez votre vieux loup rapide, je vous l''échangerai contre un de la nouvelle meute. Le nouveau loup sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les loups rapides que nous avons déjà dans l''enclos pour voir à quoi il ressemblera.'),
(7662,'Si vous m''amenez votre vieux kodo, je vous l''échangerai contre un du nouveau troupeau. Le nouveau kodo sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les grands kodos que nous avons déjà dans l''enclos pour voir parmi lesquels vous pourrez choisir.'),
(7663,'Si vous m''amenez votre vieux kodo, je vous l''échangerai contre un du nouveau troupeau. Le nouveau kodo sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les grands kodos que nous avons déjà dans l''enclos pour voir parmi lesquels vous pourrez choisir.'),
(7664,'Toi m''amener ton vieux raptor, moi te donner un nouveau aux griffes fraîchement aiguisées ! Le nouveau raptor sera tout aussi rapide que l''ancien, mais avec une nouvelle allure. Tu peux regarder les raptors rapides ici pour voir parmi lesquels tu pourras choisir.'),
(7665,'Toi m''amener ton vieux raptor, moi te donner un nouveau aux griffes fraîchement aiguisées ! Le nouveau raptor sera tout aussi rapide que l''ancien, mais avec une nouvelle allure. Tu peux regarder les raptors rapides ici pour voir parmi lesquels tu pourras choisir.'),
(7666,'Vous retournez à la Scholomance, $n ? Vous avez déjà payé un prix si élevé pour utiliser le scrutateur de divination ; vous aimeriez peut-être en emporter un autre. Avec lui, vous pourriez affronter de nouveau les périls du Grand ossuaire.$b$bJe vous en prie, prenez-le. Vous l''avez bien mérité.'),
(7669,'Vous retournez à la Scholomance, $n ? Vous avez déjà payé un prix si élevé pour utiliser le scrutateur de divination ; vous aimeriez peut-être en emporter un autre. Avec lui, vous pourriez affronter de nouveau les périls du Grand ossuaire.$b$bJe vous en prie, prenez-le. Vous l''avez bien mérité.'),
(7671,'Si vous m''amenez votre vieux sabre-de-givre, je vous l''échangerai contre un de la nouvelle meute. Le nouveau sabre rapide sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les sabres rapides que nous avons déjà dans l''enclos pour voir à quoi il ressemblera.'),
(7672,'Si vous m''amenez votre vieux sabre-de-nuit, je vous l''échangerai contre un de la nouvelle meute. Le nouveau sabre rapide sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les sabres rapides que nous avons déjà dans l''enclos pour voir à quoi il ressemblera.'),
(7673,'Amène-moi ton vieux bélier, je te l''échangerai contre un du nouveau troupeau ! Le nouveau bélier sera tout aussi rapide que l''ancien, mais avec une nouvelle allure. Tu peux regarder les béliers rapides ici pour voir parmi lesquels tu pourras choisir.'),
(7674,'Amène-moi ton vieux bélier, je te l''échangerai contre un du nouveau troupeau ! Le nouveau bélier sera tout aussi rapide que l''ancien, mais avec une nouvelle allure. Tu peux regarder les béliers rapides ici pour voir parmi lesquels tu pourras choisir.'),
(7675,'Si vous montez encore ce vieux mécanotrotteur bleu glacé modèle A, vous voudrez sûrement l''échanger contre un modèle plus récent. Votre nouveau mécanotrotteur rapide garde exactement la même vitesse que l''ancien, avec une toute nouvelle allure. Vous pouvez regarder les mécanotrotteurs rapides ici pour voir les superbes modèles parmi lesquels vous pourrez choisir.'),
(7676,'Si vous montez encore ce vieux mécanotrotteur blanc modèle A, vous voudrez sûrement l''échanger contre un modèle plus récent. Votre nouveau mécanotrotteur rapide garde exactement la même vitesse que l''ancien, avec une toute nouvelle allure. Vous pouvez regarder les mécanotrotteurs rapides ici pour voir les superbes modèles parmi lesquels vous pourrez choisir.'),
(7677,'Si vous m''amenez votre étalon blanc, je vous l''échangerai contre un du nouveau troupeau. Le nouveau cheval sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les destriers rapides ici pour voir à quoi il ressemblera.'),
(7678,'Si vous m''amenez votre palomino, je vous l''échangerai contre un du nouveau troupeau. Le nouveau cheval sera tout aussi rapide que l''ancien, mais il aura une autre allure. Vous pouvez regarder les destriers rapides ici pour voir à quoi il ressemblera.'),
(7788,'Vous avez prouvé votre valeur dans nos efforts au goulet des Chanteguerre. Continuez à aider la cause et apportez-moi d''autres marques d''honneur. Faites-le, et vous gagnerez encore plus notre confiance.'),
(7789,'<Le capitaine Brise-crâne rugit de triomphe.>$B$BCombien de temps tiendront-ils encore ? Combien de raclures de l''Alliance devront encore périr aux mains de la Horde pour qu''ils battent en retraite ? Seul le temps nous le dira, $R... '),
(7863,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au goulet des Chanteguerre. $B$BÀ mesure que vous ferez vos preuves dans le goulet, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(7864,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au goulet des Chanteguerre. $B$BÀ mesure que vous ferez vos preuves dans le goulet, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(7865,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au goulet des Chanteguerre.$B$BÀ mesure que vous ferez vos preuves dans le goulet, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(7866,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au goulet des Chanteguerre. $B$BÀ mesure que vous ferez vos preuves dans le goulet, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(7867,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au goulet des Chanteguerre. $B$BÀ mesure que vous ferez vos preuves dans le goulet, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(7868,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au goulet des Chanteguerre.$B$BÀ mesure que vous ferez vos preuves dans le goulet, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(7871,'Vous avez prouvé votre valeur dans nos efforts au goulet des Chanteguerre. Continuez à aider la cause et apportez-moi d''autres marques d''honneur. Faites-le, et vous gagnerez encore plus notre confiance.'),
(7872,'Vous avez prouvé votre valeur dans nos efforts au goulet des Chanteguerre. Continuez à aider la cause et apportez-moi d''autres marques d''honneur. Faites-le, et vous gagnerez encore plus notre confiance.'),
(7873,'Vous avez prouvé votre valeur dans nos efforts au goulet des Chanteguerre. Continuez à aider la cause et apportez-moi d''autres marques d''honneur. Faites-le, et vous gagnerez encore plus notre confiance.'),
(7874,'<Le capitaine Brise-crâne rugit de triomphe.>$B$BCombien de temps tiendront-ils encore ? Combien de raclures de l''Alliance devront encore périr aux mains de la Horde pour qu''ils battent en retraite ? Seul le temps nous le dira, $R... '),
(7875,'<Le capitaine Brise-crâne rugit de triomphe.>$B$BCombien de temps tiendront-ils encore ? Combien de raclures de l''Alliance devront encore périr aux mains de la Horde pour qu''ils battent en retraite ? Seul le temps nous le dira, $R... '),
(7876,'<Le capitaine Brise-crâne rugit de triomphe.>$B$BCombien de temps tiendront-ils encore ? Combien de raclures de l''Alliance devront encore périr aux mains de la Horde pour qu''ils battent en retraite ? Seul le temps nous le dira, $R... '),
(7886,'Merci, $n. Vos exploits au goulet des Chanteguerre résonnent dans toute la forêt d''Orneval.'),
(7887,'Merci, $n. Vos exploits au goulet des Chanteguerre résonnent dans toute la forêt d''Orneval.'),
(7888,'Merci, $n. Vos exploits au goulet des Chanteguerre résonnent dans toute la forêt d''Orneval.'),
(7921,'Merci, $n. Vos exploits au goulet des Chanteguerre résonnent dans toute la forêt d''Orneval.'),
(7922,'Les elfes de la nuit et leurs alliés doivent trembler au moindre murmure de votre nom ! Pour la Horde !'),
(7923,'Les elfes de la nuit et leurs alliés doivent trembler au moindre murmure de votre nom ! Pour la Horde !'),
(7924,'Les elfes de la nuit et leurs alliés doivent trembler au moindre murmure de votre nom ! Pour la Horde !'),
(7925,'Les elfes de la nuit et leurs alliés doivent trembler au moindre murmure de votre nom ! Pour la Horde !'),
(8041,'Salut à vous, $c. Je suis Jin''rokh le Briseur, troll de Mugamba. Nous, de la tribu Zandalar, reconnaissons vos accomplissements. Nous saluons votre ténacité et votre force de volonté.$b$bPortez ce talisman autour du cou, $c. Laissez la force du mont Mugamba couler en vous. Soyez $grenforcé:renforcée; quand vous abattez nos ennemis !'),
(8045,'Sachez ceci, $gpaïen:païenne; : c''est une catastrophe qui nous a réunis. Vos coutumes païennes ne sont ni comprises ni appréciées des Zandalar, mais nous sommes un peuple juste. Portez cette marque autour du cou. Elle servira à la fois d''avertissement pour nos ennemis et de symbole de votre amitié envers les Zandalar.$B$BContinuez à servir notre peuple et j''amplifierai la puissance de la marque.'),
(8049,'Acceptez ce talisman en signe de notre reconnaissance, $gprêtre:prêtresse;.$B$BL''Œil de Zuldazar gagnera en puissance à mesure que votre lien avec les trolls Zandalar se renforcera. Revenez me voir régulièrement et j''imprégnerai le joyau.'),
(8080,'Vous avez la marque ! Excellent travail ! J''enverrai les ressources à nos intendants, qui pourront vite les répartir entre nos troupes.$B$BMerci, $n. Ce sont bien des missions réussies comme la vôtre qui permettent vraiment de gagner les guerres.'),
(8081,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les fantassins que par les grands maréchaux.'),
(8101,'$R, le caillou serti dans la monture de ce talisman vient du mont Kajaro, dans les mers du Sud. Le mont Kajaro est une région instable, marquée par des éruptions volcaniques violentes et souvent magiques.$B$BÀ mesure que votre lien avec les trolls Zandalar grandira, la puissance de ce caillou grandira aussi. Servez-vous de sa puissance pour abattre nos ennemis. Soyez comme la montagne : vif, explosif, mortel...'),
(8106,'Acceptez ce talisman, $c. Acceptez-le et servez-vous de sa puissance pour abattre nos ennemis communs.$b$bSachez que vous portez autour du cou un morceau d''histoire. Kezan était autrefois un grand territoire de l''empire Zandalar. Hélas, la souillure des princes marchands gobelins a chassé mes fiers frères et sœurs.$b$bKezan abrite aujourd''hui Gouffrefer, la capitale des gobelins ; mais sachez qu''avant la souillure, elle connaissait la grandeur. Aujourd''hui encore, Kezan est considérée comme une terre sacrée par mon peuple.'),
(8110,'Tu vois cette algue, man ? Elle vient des mers du Sud. On ajoute juste un peu de mojo et un peu de magie, et elle prend les propriétés qui conviennent le mieux à son propriétaire.$b$bT''es $gun:une; $c, alors c''est facile, man. Enroule-la autour de ton cou et pense à la nature, aux écureuils, ou à ce que vous aimez, vous autres.'),
(8116,'Toi et Maywiki, vous avez quelque chose en commun, man. On est tous les deux chamans ! Bon, Maywiki est plutôt une mystique et toi plutôt $gun débutant:une débutante;. Mais on sait tous les deux ce qu''apportent les grands esprits.$B$BEn cadeau, je te donne cet orbe à porter autour du cou. Regarde bien dedans et vois le village de Voodress dans les mers du Sud ! Qu''il te remonte le moral !'),
(8123,'<La nécrotraqueuse Mortis sourit.>$b$bUn autre coup décisif a été porté à nos ennemis, $n. Grâce à vos actes, le bassin Arathi sera bientôt aux mains des Profanateurs. '),
(8124,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les grunts que par les grands seigneurs de guerre.'),
(8141,'Vous progressez vite, $gjeune:jeune; $c. Il est peut-être temps de vous initier à la Shera Ali''kh, « Main de la Mort » en zandalari. Depuis des milliers d''années, nous jouons le rôle d''assassins pour l''empire Zandalar. Trop longtemps, nous sommes restés les bras croisés, laissant les Hakkari gagner en puissance. Une fois de plus, nous affrontons Hakkar, mais cette fois sans le soutien d''un front $r uni. C''est à vous et à vos alliés d''aider à vaincre le dieu du Sang et ses serviteurs !$b$bPortez ce talisman et qu''il vous aide dans vos voyages.'),
(8145,'Chez les Zandalari, le métier de chasseur est vénéré. Nos plus grands chasseurs se rendent au bord du Maelström pour prouver leur détermination.$B$BAu cœur de la mer, ils arrachent des brins de varech appelés vrilles du Maelström. Ce varech est ensuite tissé en un talisman enchanté pour améliorer leur précision et leur puissance.$B$BJe vous accorde maintenant un seul tissage de vrille du Maelström. À mesure que votre lien avec les Zandalar grandira, je tisserai davantage de puissance dans le talisman.'),
(8154,'Vous avez la marque ! Excellent travail ! J''enverrai les ressources à nos intendants, qui pourront vite les répartir entre nos troupes.$B$BMerci, $n. Ce sont bien des missions réussies comme la vôtre qui permettent vraiment de gagner les guerres.'),
(8155,'Vous avez la marque ! Excellent travail ! J''enverrai les ressources à nos intendants, qui pourront vite les répartir entre nos troupes.$B$BMerci, $n. Ce sont bien des missions réussies comme la vôtre qui permettent vraiment de gagner les guerres.'),
(8156,'Vous avez la marque ! Excellent travail ! J''enverrai les ressources à nos intendants, qui pourront vite les répartir entre nos troupes.$B$BMerci, $n. Ce sont bien des missions réussies comme la vôtre qui permettent vraiment de gagner les guerres.'),
(8157,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les fantassins que par les grands maréchaux.'),
(8158,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les fantassins que par les grands maréchaux.'),
(8159,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les fantassins que par les grands maréchaux.'),
(8160,'<La nécrotraqueuse Mortis sourit.>$b$bUn autre coup décisif a été porté à nos ennemis, $n. Grâce à vos actes, le bassin Arathi sera bientôt aux mains des Profanateurs. '),
(8161,'<La nécrotraqueuse Mortis sourit.>$b$bUn autre coup décisif a été porté à nos ennemis, $n. Grâce à vos actes, le bassin Arathi sera bientôt aux mains des Profanateurs. '),
(8162,'<La nécrotraqueuse Mortis sourit.>$b$bUn autre coup décisif a été porté à nos ennemis, $n. Grâce à vos actes, le bassin Arathi sera bientôt aux mains des Profanateurs. '),
(8163,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les grunts que par les grands seigneurs de guerre.'),
(8164,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les grunts que par les grands seigneurs de guerre.'),
(8165,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les grunts que par les grands seigneurs de guerre.'),
(8228,'Il y aura un concours de pêche à Baie-du-Butin ce dimanche ! Voici ses règles si vous souhaitez y participer !'),
(8229,'Concours de pêche à Baie-du-Butin ce dimanche ! Voilà les règles !'),
(8259,'Ah, $n... vos efforts contre Sombre-faucheur ont été extraordinaires ; des efforts, si je puis me permettre, qui méritaient une bien meilleure récompense que celle que vous avez reçue. Je vous en prie, acceptez ce heaume comme un cadeau supplémentaire pour vos accomplissements à la Scholomance.$B$BEncore merci.'),
(8260,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au bassin Arathi.$b$bÀ mesure que vous ferez vos preuves dans le bassin, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(8261,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au bassin Arathi.$b$bÀ mesure que vous ferez vos preuves dans le bassin, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(8262,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au bassin Arathi.$B$BÀ mesure que vous ferez vos preuves dans le bassin, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(8263,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au bassin Arathi.$b$bÀ mesure que vous ferez vos preuves dans le bassin, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(8264,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au bassin Arathi.$b$bÀ mesure que vous ferez vos preuves dans le bassin, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Amical avec nous, et les bandages quand vous êtes Honoré.'),
(8265,'Vous avez assurément commencé à faire vos preuves auprès de nous, $n. En récompense, prenez ce colis ! Vous y trouverez des rations et des bandages utilisables uniquement au bassin Arathi.$B$BÀ mesure que vous ferez vos preuves dans le bassin, ces objets vous seront proposés à l''achat. Les rations deviennent disponibles quand vous êtes Honoré avec nous, et les bandages quand vous êtes Révéré.'),
(8266,'Eh bien, vous n''avez pas fui face à la défaite. Vous avez tenu bon, $n, et au fond, c''est ce qui fait $gun vrai héros:une vraie héroïne;. Vous gagnerez sans doute la prochaine fois... mais nous vous remercions tout de même de vos efforts.'),
(8267,'Eh bien, vous n''avez pas fui face à la défaite. Vous avez tenu bon, $n, et au fond, c''est ce qui fait $gun vrai héros:une vraie héroïne;. Vous gagnerez sans doute la prochaine fois... mais nous vous remercions tout de même de vos efforts.'),
(8268,'Eh bien, vous n''avez pas fui face à la défaite. Vous avez tenu bon, $n, et au fond, c''est ce qui fait $gun vrai héros:une vraie héroïne;. Vous gagnerez sans doute la prochaine fois... mais nous vous remercions tout de même de vos efforts.'),
(8269,'Eh bien, vous n''avez pas fui face à la défaite. Vous avez tenu bon, $n, et au fond, c''est ce qui fait $gun vrai héros:une vraie héroïne;. Vous gagnerez sans doute la prochaine fois... mais nous vous remercions tout de même de vos efforts.'),
(8271,'En tant que $ghéros:héroïne; des Foudrepique, vous pouvez choisir un objet parmi ces trésors récemment pil... euh, récupérés.'),
(8272,'Qu''est-ce que ça fait, $n ? Qu''est-ce que ça fait d''écraser vos ennemis et de voir leurs lignes se disloquer ? C''est bon, hein ?$B$BVous méritez une récompense pour cet acte héroïque, $gsoldat:soldate;.'),
(8273,'N''est-ce pas intéressant ? Vous dites avoir trouvé cette tablette sur un petit îlot désert près des falaises du Guet, dans les Hinterlands, $c ? Très intéressant, vraiment. <Oran range soigneusement la tablette et se frotte les mains.>$B$BJe vous remercie de vos efforts dans cette affaire. Notre Dame noire sera très satisfaite de cette découverte. Tenez, permettez-moi de vous récompenser à la mesure de votre travail.'),
(8291,'Vous avez prouvé votre valeur dans nos efforts au goulet des Chanteguerre. Continuez à aider la cause et apportez-moi d''autres marques d''honneur. Faites-le, et vous gagnerez encore plus notre confiance.'),
(8292,'Merci, $n. Vos exploits au goulet des Chanteguerre résonnent dans toute la forêt d''Orneval.'),
(8293,'Les elfes de la nuit et leurs alliés doivent trembler au moindre murmure de votre nom ! Pour la Horde !$b$bVous avez prouvé votre valeur dans nos efforts au goulet des Chanteguerre. Continuez à vous déchaîner contre les Sentinelles d''Aile-argent ! Apportez-moi d''autres marques d''honneur !'),
(8294,'<Le capitaine Brise-crâne rugit de triomphe.>$B$BCombien de temps tiendront-ils encore ? Combien de raclures de l''Alliance devront encore périr aux mains de la Horde pour qu''ils battent en retraite ? Seul le temps nous le dira, $R... '),
(8297,'Vous avez la marque ! Excellent travail ! J''enverrai les ressources à nos intendants, qui pourront vite les répartir entre nos troupes.$B$BMerci, $n. Ce sont bien des missions réussies comme la vôtre qui permettent vraiment de gagner les guerres.'),
(8298,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les fantassins que par les grands maréchaux.'),
(8299,'<La nécrotraqueuse Mortis sourit.>$b$bUn autre coup décisif a été porté à nos ennemis, $n. Grâce à vos actes, le bassin Arathi sera bientôt aux mains des Profanateurs. '),
(8300,'Très bien. Je les fais parvenir immédiatement à nos intendants, et une citation pour vos actes sera envoyée à mes supérieurs.$B$BEncore une fois, merci, $n. Vos contributions à nos combats sont remarquées aussi bien par les grunts que par les grands seigneurs de guerre.'),
(8316,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8376,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8377,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8378,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8379,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8380,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8381,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8382,'La guerre arrive, $n, et avec elle des horreurs indicibles. Vous avez fait tout ce qu''on pouvait vous demander, et pour cela vous méritez une récompense.$B$BSi cette... cette prophétie venait à s''accomplir...$B$B<Le géologue Mort-alouette pâlit.>$B$BL''avenir de nous tous pourrait toucher à sa fin.$B$BCes armements vous seront inestimables pour votre campagne dans ce désert.'),
(8555,'Eranikus, Vaelastrasz et Azuregos... Vous connaissez sans doute ces dragons, $gmortel:mortelle;. Ce n''est donc pas un hasard s''ils ont joué un rôle si influent en tant que gardiens de notre monde.$B$BMalheureusement, et ma propre naïveté y est en partie pour quelque chose, que ce soit par les agents des dieux très anciens ou par la trahison de ceux qui se disaient leurs amis, chacun de ces gardiens a connu un sort tragique. L''ampleur de ces drames a nourri ma propre méfiance envers votre espèce.$B$BRetrouvez-les... Et $R, préparez-vous au pire.'),
(8565,'Ah, oui ! Bien sûr, nous n''oublierions pas vos accomplissements passés au bassin Arathi.'),
(8566,'Ah, oui ! Bien sûr, nous n''oublierions pas vos accomplissements passés au bassin Arathi.'),
(8567,'Ah, oui ! Bien sûr, nous n''oublierions pas vos accomplissements passés au goulet des Chanteguerre.'),
(8568,'Ah, oui ! Bien sûr, nous n''oublierions pas vos accomplissements passés au goulet des Chanteguerre.'),
(8569,'Ah, oui ! Bien sûr, nous n''oublierions pas vos accomplissements passés au goulet des Chanteguerre.'),
(8570,'Ah, oui ! Bien sûr, nous n''oublierions pas vos accomplissements passés au goulet des Chanteguerre.'),
(8576,'Commençons par le commencement, $n ! Il faut comprendre ce qu''Azuregos a écrit dans ce registre.$B$BVous dites qu''il vous a demandé de fabriquer une bouée en arcanite et que c''est le schéma ? Bizarre qu''il ait écrit ça en draconique. Ce vieux bouc sait que je ne sais pas lire ce charabia.$B$BSi ça doit marcher, il va me falloir mes lunettes de divination, un poulet de deux cent cinquante kilos et le tome II du « Draconique pour les nuls ». Pas forcément dans cet ordre.'),
(8619,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8635,'Les batailles des âges passés sont les graines d''où naissent les légendes. Votre époque est celle des héros, $gjeune:jeune;. Puisse votre légende prendre racine et prospérer.$B$BJe vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8636,'Ce qui est fait de vie est condamné à mourir et à retourner à la terre, mais ce qui est fait d''esprit vit éternellement. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8642,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8643,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8644,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8645,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8646,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8647,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8648,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8649,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8650,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8651,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8652,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8653,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8654,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8670,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8671,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8672,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8673,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8674,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8675,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8676,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8677,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8678,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8679,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8680,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8681,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8682,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8683,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8684,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8685,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8686,'Votre esprit brûle de vie, $gjeune:jeune; $c. J''accepte l''hommage que vous me rendez et vous offre en retour ce présent...'),
(8688,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8713,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8714,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8715,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8716,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8717,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8718,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8719,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8720,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8721,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8722,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8723,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8724,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8725,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8726,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8727,'Les cieux, dans leurs innombrables étoiles, détiennent les réponses aux mystères de la terre, $n. Les sages, et les chanceux, pourraient-ils alors lever les yeux et y trouver la vérité ?'),
(8742,'Le Sceptre des Sables changeants est de nouveau entier, $n.$B$BC''est vous qui devez utiliser le sceptre. C''est vous qui devez annoncer la prochaine ère de votre peuple.$B$BVous devez attendre que les armées de la Horde et de l''Alliance arrivent en Silithus avant de pouvoir frapper le gong du Scarabée. '),
(8744,'L''étiquette de ce cadeau indique :$b$bPour $n,$b$bQue votre fête du Grand-Hiver soit joyeuse et lumineuse !'),
(8745,'Salutations, $gchampion:championne;. Je suis Jonathan, gardien du gong sacré et guetteur éternel du Vol de bronze.$B$BL''Intemporel en personne m''a donné le pouvoir de vous accorder l''objet de votre choix dans son trésor hors du temps. Puisse-t-il vous aider dans vos batailles contre C''Thun.'),
(8747,'Impressionnant, petit être. Vous vous êtes donné beaucoup de mal pour gagner la faveur du Vol de bronze. Votre dévouement est remarqué.$B$BLa chevalière du défenseur vous offrira une protection supérieure contre les forces du mal.$B$BAttention : une fois votre voie choisie, vous n''aurez aucun recours si vous changez d''avis.'),
(8752,'Impressionnant, petit être. Vous vous êtes donné beaucoup de mal pour gagner la faveur du Vol de bronze. Votre dévouement est remarqué.$B$BLa chevalière du conquérant améliorera grandement vos attaques physiques.$B$BAttention : une fois votre voie choisie, vous n''aurez aucun recours si vous changez d''avis.'),
(8757,'Impressionnant, petit être. Vous vous êtes donné beaucoup de mal pour gagner la faveur du Vol de bronze. Votre dévouement est remarqué.$B$BLa chevalière de l''invocateur améliorera grandement vos capacités magiques et naturelles.$B$BAttention : une fois votre voie choisie, vous n''aurez aucun recours si vous changez d''avis.'),
(8767,'On dirait que ce cadeau a été secoué plusieurs fois. L''étiquette indique :$b$bPour $gun:une; $r $c très spécial.'),
(8768,'Ce cadeau à l''emballage festif porte votre nom.$b$bAttendez, il vient de bouger ?'),
(8769,'Joyeuse fête du Grand-Hiver de la part de vos amis des Pâturages de Bois-fumé.'),
(8788,'On dirait que ce cadeau a été secoué plusieurs fois. L''étiquette indique :$b$bPour $gun:une; $r $c très spécial.'),
(8798,'Dites donc ! Vous savez quoi ?! Vous êtes $gingénieur:ingénieure; vous aussi ! Alors, comme vous m''avez aidé à donner une leçon à mes amis, je vais vous apprendre à fabriquer votre propre yéti mécanique ! Comme ça, la fête pourra durer à jamais, et vous pourrez faire peur à qui vous voudrez ! À condition de dénicher les composants pour le fabriquer, bien sûr. $B$BQu''en dites-vous, $n ? Vous voulez apprendre le secret de fabrication d''un yéti mécanique ?'),
(8803,'Le mot sur ce cadeau indique :$b$bPour $n,$b$bEn espérant que cela vous aidera à répandre chaleur et bonne humeur des fêtes dans tout Azeroth.$b$bDe la part de Grand-père Hiver'),
(8866,'C''est bon de savoir que les gens de cette terre rendent encore hommage aux races anciennes. Je vous souhaite le meilleur, $n, et vous offre ce présent...'),
(8952,'Je n''arrive pas à croire que nos vies soient pour ainsi dire perdues à cause d''un stupide médaillon ! Et vous êtes $gsûr:sûre; qu''Anthion a parlé de Bodley ?$B$BBon, vous avez fait votre travail, alors réglons la question de votre récompense.'),
(8955,'Je n''arrive pas à croire que nos vies soient pour ainsi dire perdues à cause d''un stupide médaillon ! Et vous êtes $gsûr:sûre; qu''Anthion a parlé de Bodley ?$B$BBon, vous avez fait votre travail, alors réglons la question de votre récompense.'),
(9000,'Vous allez me manquer, $n. Je vous dois une telle reconnaissance ; je crois que je ne pourrai jamais m''en acquitter.$B$BJ''espère que votre nouvelle armure de tête et de torse vous plaira, et qu''elle vous protégera longtemps.'),
(9003,'Vous allez me manquer, $n. Je vous dois une telle reconnaissance ; je crois que je ne pourrai jamais m''en acquitter.$B$BJ''espère que votre nouvelle armure de tête et de torse vous plaira, et qu''elle vous protégera longtemps.'),
(9008,'Vous allez vraiment me manquer, $n. J''ai envers vous une dette que je ne pourrai peut-être jamais rembourser.$B$BProfitez de votre nouvelle armure de tête et de torse. Puisse-t-elle vous protéger longtemps et vous aider à atteindre un honneur plus grand encore !'),
(9012,'Vous allez vraiment me manquer, $n. J''ai envers vous une dette que je ne pourrai peut-être jamais rembourser.$B$BProfitez de votre nouvelle armure de tête et de torse. Puisse-t-elle vous protéger longtemps et vous aider à atteindre un honneur plus grand encore !'),
(9014,'Vous allez vraiment me manquer, $n. J''ai envers vous une dette que je ne pourrai peut-être jamais rembourser.$B$BProfitez de votre nouvelle armure de tête et de torse. Puisse-t-elle vous protéger longtemps et vous aider à atteindre un honneur plus grand encore !'),
(9018,'Cette malédiction s''est abattue sur nous pour un simple médaillon. Le seigneur Valthalak sait vraiment garder rancune.$B$BNous nous efforcerons de trouver les morceaux restants, avant que je connaisse une fin prématurée, j''espère. Mais d''abord, voyons votre récompense.'),
(9021,'Cette malédiction s''est abattue sur nous pour un simple médaillon. Le seigneur Valthalak sait vraiment garder rancune.$B$BNous nous efforcerons de trouver les morceaux restants, avant que je connaisse une fin prématurée, j''espère. Mais d''abord, voyons votre récompense.'),
(9029,'Une odeur agréable s''élève du chaudron.'),
(9032,'Je suis tellement content que vous puissiez me voir. Enfin quelqu''un à qui parler !$B$BVoulez-vous nous aider, $n ? Nous aider à réparer le mal que nous avons fait et à remettre les choses en ordre ? S''il est vrai que vous avez déjà le fragment supérieur de l''amulette du seigneur Valthalak, je pense pouvoir vous indiquer comment obtenir les deux autres parties, les réunir et mettre fin à tout cela.$B$BOh, au fait, bonjour, je m''appelle Bodley. Enchanté !'),
(9165,'<Le commandant des expéditions Metz prend la commission et la signe.>$B$BExcellent travail, $n. Remarquable, même ! Prenez ceci en gage de notre reconnaissance. Sans jeu de mots, $gle bleu:la bleue;.'),
(9203,'Pas de commentaire.$B$B<Le maître de meute Stonebruiser vous lance un regard noir.>$B$BJ''ai dit pas de commentaire ! Maintenant, disparaissez de ma vue !'),
(9221,'Bonne journée, $n. Ce fut un plaisir de faire affaire avec vous.'),
(9222,'Bonne journée, $n. Ce fut un plaisir de faire affaire avec vous.'),
(9223,'Bonne journée, $n. Ce fut un plaisir de faire affaire avec vous.'),
(9224,'Bonne journée, $n. Ce fut un plaisir de faire affaire avec vous.'),
(9237,'Voici votre commande, $n. Livrée comme promis !'),
(9238,'Voilà un visage que je ne m''attendais pas à revoir si tôt.$B$BC''est une très bonne nouvelle, $n, à plus d''un titre que vous ne pouvez l''imaginer.'),
(9239,'Voici votre commande, $n. Livrée comme promis !'),
(9240,'Voici votre commande, $n. Livrée comme promis !'),
(9243,'Voici votre commande, $n. Livrée comme promis !'),
(9244,'Voici votre commande, $n. Livrée comme promis !'),
(9245,'Voici votre commande, $n. Livrée comme promis !'),
(9246,'Voici votre commande, $n. Livrée comme promis !'),
(9257,'Il ne faut pas sous-estimer l''ampleur de cet accomplissement, $n. Vous avez fait ce que la plupart auraient cru impossible. Mais c''était écrit. Le bâton a fait son choix...'),
(9266,'Merci, $n. Vous êtes en bonne voie pour vous racheter auprès de notre belle ville.'),
(9267,'Je suis content que vous reconnaissiez vos erreurs, $n. Continuez à apporter des fournitures ; on ne va pas vous oublier si facilement, $Gmon gaillard:ma belle; !'),
(9268,'Continuez comme ça, $n. Nous, les gobelins, on n''oublie pas si facilement !'),
(9269,'Il ne faut pas sous-estimer l''ampleur de cet accomplissement, $n. Vous avez fait ce que la plupart auraient cru impossible. Mais c''était écrit. Le bâton a fait son choix...'),
(9271,'Il ne faut pas sous-estimer l''ampleur de cet accomplissement, $n. Vous avez fait ce que la plupart auraient cru impossible. Mais c''était écrit. Le bâton a fait son choix...'),
(9272,'Yarrr... si t''as envie de profiter de la compagnie de vieux loups de mer comme nous, t''as intérêt à arrêter de t''habiller comme un vaurien ! Tiens, mets quelque chose de convenable avant que je te fasse passer sous la quille.$B$BÇa t''ira mieux qu''à ce vieux chien de Ben l''Œil-rouge. On l''a perdu dans une tempête du diable en mer.$B$BPorte-les avec fierté, matelot !'),
(9386,'Vous avez prouvé que vous n''êtes pas totalement $ginutile:inutile;, $gmortel:mortelle;.'),
(65593,'Comme prévu. Excellent travail, $n.$B$B$B$BLes imbéciles.'),
(65597,'Impressionnant. Très impressionnant. Les sayaad sont spécialisés dans la chasse aux mortels. Bien des $C se sont crus assez forts pour en commander un, pour finir par être eux-mêmes commandés.$B$BCette épreuve ne vous a pas $gbrisé:brisée;, $n, et vos efforts ont mérité leur récompense. Je vais vous enseigner le sort pour invoquer l''incube.'),
(78088,'Vous avez eu raison de m''apporter ceci.'),
(78143,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.

Si vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(78150,'Grâce à vos dons, la bibliothèque prospère.$B$BJe vous en prie, prenez ceci.'),
(78261,'<Vous placez la Corne de Xelthos dans le coffre.>'),
(78270,'Beau travail, $n. J''imagine que c''était du gâteau pour quelqu''un de votre métier.$B$BComme promis, voici la marchandise.'),
(78676,'<Vous placez l''Œil de Bhossca dans le coffre.>'),
(78823,'Eh bien. Voilà qui est fort intéressant...'),
(78830,'Voilà une plume à votre chapeau ! Bien joué, $n.

Vous pouvez vous reposer ici un moment, si vous voulez. Je suis sûr que votre traversée du désert a été éprouvante.'),
(79096,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.

Si vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(79229,'Ah, alors vous en avez trouvé un autre...'),
(79362,'Merci, $n.'),
(79363,'Merci, $n.'),
(79365,'Merci, $n.'),
(79366,'Merci, $n.'),
(79442,'Merci, $n.'),
(79536,'Grâce à vos dons, la bibliothèque prospère.$B$BJe vous en prie, prenez ceci.'),
(79624,'Toi avoir recette ? Skonk écoute.'),
(79677,'Bon travail, copain $r. Maintenant on cuisine pour de vrai !'),
(81730,'Bien joué ! Vos services seront bien récompensés. Peut-être une autre mission ?'),
(81857,'Bien joué ! Vos services seront bien récompensés. Peut-être une autre mission ?'),
(81871,'Bien joué ! Vos services seront bien récompensés. Peut-être une autre mission ?'),
(81900,'Parlez-moi davantage de cette bête, $r. Nos intérêts pourraient converger.'),
(81917,'Intéressant... oui, je peux travailler avec ça.'),
(81949,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.$B$BSi vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(82084,'Votre grimoire est prêt, $N. Puissiez-vous remplir ses pages de secrets arcaniques dignes des anciennes bibliothèques d''Elun''dris et de Zuldazar.'),
(82208,'Grâce à vos dons, la bibliothèque prospère.

Je vous en prie, prenez ceci.'),
(83934,'Hé ! C''est génial ! $B$BSi vous trouvez d''autres de nos pièces, venez me voir. On a un grand choix de marchandises et on sera ravis de faire du troc !'),
(84155,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84156,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84157,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84158,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84159,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84160,'Ah, oui. Ce vieux gobelin va être très content de ce sang. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84161,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84162,'Ah, oui. Mux va être très content de ceci. Ces brassards faisaient partie d''un ensemble d''armure plus grand. Si vous voulez bien m''aider davantage, je serais prêt à envisager de vous céder le reste.'),
(84185,'Je n''arrive pas à croire que nos vies soient pour ainsi dire perdues à cause d''un stupide médaillon ! Et vous êtes $gsûr:sûre; qu''Anthion a parlé de Bodley ?$B$BBon, vous avez fait votre travail, alors réglons la question de votre récompense.'),
(84203,'Vous allez vraiment me manquer, $n. J''ai envers vous une dette que je ne pourrai peut-être jamais rembourser. Profitez de votre nouvelle armure de tête et de torse. Puisse-t-elle vous protéger longtemps et vous aider à atteindre un honneur plus grand encore !'),
(84377,'Le chef de guerre de la Horde noire est enfin mort...$B$BC''est la fin d''une ère de terreur sur nos terres. Et, peut-être, un atout dans nos efforts contre la Horde.$B$BTout Hurlevent doit apprendre votre victoire !'),
(84399,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.$B$BSi vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(84400,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.$B$BSi vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(84401,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.$B$BSi vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(84402,'Merci, $n. Notre savoir s''enrichit grâce à vos efforts.$B$BSi vous découvrez d''autres ouvrages magiques qui pourraient profiter à la bibliothèque, apportez-les-moi, je vous prie.'),
(86574,'Vous avez retrouvé la livraison disparue ?$B$BOh, je ne savais pas que la coursière n''était pas arrivée. C''est... vraiment tragique...$B$BJe ferai bon usage de ces fournitures pour que sa perte ne soit pas vaine.'),
(86577,'Ah, ces échantillons sont... gluants.

Vous voyez comme ils sont couverts de tumeurs et de pustules ? Ces animaux souffraient atrocement. C''est sans doute ce qui les rend agressifs.

Mais je ne sais pas comment les guérir. Je soupçonne que la solution se trouve sur Hyjal, et que nous ne faisons que subir les conséquences.'),
(86612,'Fascinant ! Cette gemme a absorbé une part de la puissance gangrenée contenue dans les eaux maudites qui descendent vers Gangrebois. Il faudra d''autres recherches, mais je pourrai peut-être en tirer... quelque chose. Si c''était un artefact sacré d''avant la guerre, il a peut-être son propre pouvoir et, combiné à la souillure démoniaque, il est prometteur.$B$BBien joué, $c !'),
(86613,'Nos outils !$B$BQuand les troggs ont envahi le camp, nous avons dû laisser la plupart de nos outils. Ils nous seront d''une grande aide quand nous aurons maîtrisé cette invasion et pourrons reprendre le travail !'),
(86614,'Ma barrette ! Je la croyais perdue pour de bon !$B$BAvec un peu de travail, elle va briller comme neuve. Merci de me l''avoir apportée ! Vous ne le regretterez pas.'),
(86615,'Vous l''avez trouvée ! Laissez-moi juste vérifier que tout y est... on n''est jamais trop prudent en diplomatie !

On dirait que rien n''a été égaré. Ça aurait pu être un incident diplomatique majeur ! Merci de votre aide, $c.'),
(86616,'Ah, excellent. Je vais neutraliser la puissance de ces totems Vilebranche et la rendre à la nature. Cela libérera les élémentaires pour qu''ils nous aident, et sapera la puissance des trolls.

Bon travail, <Class>.'),
(86620,'Ahh, voilà du bon travail. Tant de petits qui ont maintenant une chance d''avoir un meilleur avenir. Nous leur donnerons un nid bien chaud et beaucoup de nourriture, et ils feront de bons compagnons.

Bien joué, $c.'),
(86667,'Ce bocal est pour moi ?$B$BDe la neige ! Grenhild l''a fait ! Elle a envoyé la neige que je lui avais demandée !$B$BDommage, j''espérais qu''elle viendrait me rendre visite en personne.$B$BEnfin, merci pour vos efforts. C''est une vraie aide pour mon travail.'),
(86746,'Merci. Les Legashi sont nombreux, mais chacun d''eux tué est une vie de furbolg sauvée.

Si vous le pouvez, il y a encore beaucoup à faire dans notre lutte contre les satyres. Vous prouveriez aussi que vous êtes $gun allié:une alliée; pour les autres furbolgs d''Ursolan.'),
(86747,'Vous vous êtes encore une fois $gmontré un allié fidèle:montrée une alliée fidèle;. Je répandrai la nouvelle de vos nobles actes parmi les furbolgs d''Ursolan !'),
(86757,'Excellent travail, $n.$B$BJe déplore la situation qui nous oblige à recourir à ce genre de violence, mais si on n''arrête pas les orcs, ils envahiront Astranaar et abattront toute la forêt. Au moins, nous pourrons réutiliser le métal de leurs armes grossières pour fabriquer nos propres défenses.'),
(86758,'Ha ! Vous l''avez fait ! Je n''aurais jamais cru que ce vieux croco aurait ce qu''il mérite, mais voilà qui est fait !$B$BOh, ah... vous savez, j''ai dû me trouver un autre couteau, mais celui-là vous portera peut-être chance. Pourquoi ne pas le garder ?'),
(86791,'C''est Rageroar qui vous envoie ? Eh bien, il était temps.'),
(86796,'Je suis soulagé d''apprendre que Graal s''est échappé ; ses renseignements seront précieux. Merci, $n. Vous feriez $gun bon éclaireur:une bonne éclaireuse; vous-même.'),
(86797,'Je suis soulagé d''apprendre que Korsa est sain et sauf et que vous avez bien avancé dans l''affaiblissement des Legashi. $B$BMais je crains qu''il nous faille d''autres renforts pour vaincre le prince Halanox.'),
(86798,'Vous apportez des nouvelles des Gueule-noire d''Azshara ? Nous les croyions morts.'),
(86799,'Furze est tombé malade, d''un mal d''une férocité inhabituelle, dites-vous ?$B$BC''est bien ce que je craignais : la corruption des satyres s''abat sur nous.'),
(86804,'Voilà qui est prometteur.'),
(86925,'Papier en main, penché au-dessus du chaudron, vous commencez à comprendre les instructions griffonnées du satyre.'),
(87288,'Oh, elles sont magnifiques. C''est dommage de devoir user de violence contre des animaux aussi majestueux, mais il est important de garder les routes sûres, et ces peaux feront de belles couvertures et de beaux châles.$B$BTenez, laissez-moi vous donner quelque chose en souvenir d''eux. C''est à la fois doux et solide.'),
(87295,'Ils ont l''air parfaits ! Ils feront un beau lot de boucliers pour les soldats du coin.

Tenez, vous l''avez mérité.'),
(87318,'C''est Corma qui vous envoie ? C''est une excellente nouvelle !$B$BQuand les Sombrefer nous ont tendu une embuscade, nous avons été séparés ; je me suis cogné la tête et je ne savais plus dans quelle direction j''allais. J''ai fini ici, et je vis sur les provisions de mon sac depuis quelques jours. Mais maintenant que vous avez réussi à passer les Sombrefer, je pourrai peut-être m''échapper.$B$BIl faut juste que je rassemble mes affaires et que je reprenne mes esprits, et je trouverai un moyen de m''enfuir !$B$BElle n''a jamais renoncé à moi. Quel cœur adorable.'),
(87346,'Impressionnant, $r. Sans leur chef, les Mort-bois restants devraient être en pleine débandade. Comme promis, les guerriers libérés grâce à vos efforts combattront à vos côtés contre les Legashi.'),
(87492,'Voyons voir ça !

Il présente de fines fissures et laisse échapper de minuscules grains de poudre, mais le plus intéressant, ce sont ces stries. Ce cristal ne ressemble en rien à la pierre naturelle qu''on trouve sous le sol ici. Ces excroissances... ont quelque chose de contre-nature. Je ne sais pas ce que c''est, mais on dirait que quelque chose a fait pousser ces cristaux dans toute la région.

Inquiétant, mais qu''est-ce que ça peut signifier ?'),
(87494,'Quelle étrange écaille vous avez trouvée !

On dirait que la créature a ingéré tellement de poussière de cristal qu''elle a commencé à imprégner sa couche d''écailles. C''est sans doute le résultat d''un repas pris près d''un cristal brisé, où la poussière s''est déposée sur les plantes avant d''être ingérée.

Je soupçonne que de plus fortes doses auraient un effet profond et visible. Cette bête a eu la chance de ne pas en ingérer trop.

Je vais l''ajouter à ma collection.'),
(87760,'Ce fut un long voyage, $n, mais il en valait la peine.$B$BVous avez enfin arraché aux nagas le sceptre qu''ils utilisent pour soumettre les créatures marines à leur service. Je veillerai à ce qu''il soit détruit, et les batteurs et les tortues de mer pourront enfin vivre en paix.$B$BEncore merci. Votre persévérance a enfin été récompensée, et je vous en suis personnellement $greconnaissant:reconnaissante;.'),
(88758,'Elle est vivante ? Elle est vivante !$B$BFaites voir ce mot... « Chère Corma... » mmh... oh, jour béni ! Merci, Lumière !$B$BJe ne vous remercierai jamais assez de nous avoir réunis. J''ai hâte qu''elle revienne ici !$B$BVous nous avez rendu à tous deux un merveilleux service.'),
(88807,'Un premier pas louable, <Class>. Maintenant, attaquons les ruines elles-mêmes.'),
(88812,'Excellent travail. Avec les pierres de puissance neutralisées, la magie des Fouette-bile devrait être bien moins puissante.'),
(88857,'Alors Keldara est vivante ? Quel soulagement. J''attendrai son retour avec impatience.'),
(89001,'Bien joué, l''ami ! Je vais retaper cet endroit tout de suite. Pose-toi et souffle un peu !'),
(89013,'Ha ha ! On va bien boire ce soir. La première tournée est pour la maison !'),
(89015,'Regardez-vous ! $gUn vrai pêcheur:Une vraie pêcheuse; de la frontière ! Chapeau bas, l''ami.'),
(89053,'<Les artefacts que vous avez rassemblés pour Saria sont dans le sac à dos devant vous.>'),
(89228,'Parfait, ça va être délicieux une fois cuit !'),
(90487,'Ah... vous venez de loin.

Hyjal souffre de la souillure gangrenée qui pleut du sommet. Les terres sauvages... sont dangereuses pour les mortels.

Soyez $gprudent:prudente;, $gvoyageur:voyageuse;. La montagne n''a jamais été sûre pour les vôtres... et les dangers sont plus grands maintenant.'),
(90647,'<Tiala étudie la baguette enchantée pendant que vous lui racontez ce qui s''est passé jusqu''ici.>

Ketharas l''a créée... pour combattre Ve''han Serre-poigne ? C''est un moment incroyablement opportun, $N. Ve''han et les forces du Pacte de Noirépine sèment la pagaille ici, au sommet, ces derniers temps.

Je crois savoir exactement comment tester cette magie.'),
(90702,'Je n''arrive pas bien à lire le nom, mais le nom Belle me dit quelque chose...$B$BJe suis désolé, $n. Les années ont passé et ma mémoire n''est plus ce qu''elle était. Je vais garder ceci pour l''instant. Peut-être que ça me reviendra.'),
(90813,'Oho, t''as vraiment mis la main sur quelque chose, là ! Seuls les plus grands prospecteurs peuvent espérer miner quelque chose sur un satané géant !$B$BCe que tu tiens, c''est un morceau d''azsharite brute, plus pure que ce que les géants... excrètent d''habitude. Une trouvaille rare, et qui vaut cher !$B$BJe t''en donnerais un joli magot, si t''es d''accord pour l''échanger.'),
(90865,'Merci mille fois, $n. Leurs guetteurs éliminés, ce n''est plus qu''une question de temps avant que la présence du Fléau qui reste disparaisse.'),
(91488,'Merci, l''ami. Ça fera du bien de dormir de nouveau avec un toit au-dessus de ma tête. Et pour toi aussi, si tu veux.'),
(91564,'Excellent travail ! Maintenant, je peux rendre l''essieu de notre puits parfaitement sans frottement. Ce sera une énorme amélioration !$B$BNe vous en faites pas, je ne vous ai pas $goublié:oubliée; ! J''ai eu beaucoup de temps pour imaginer quelques idées d''ingénierie inhabituelles...'),
(91607,'Ouah ! Vous dites que vous avez miné ça directement sur un géant ? Vous êtes $gcinglé:cinglée; !$B$BC''est le plus gros morceau d''azsharite que j''aie jamais vu ; et plus pur que les... « cadeaux »... que les géants laissent d''habitude tomber dans les collines.$B$BÇa doit être lourd ; laissez-moi vous en débarrasser ! Vous aurez une généreuse prime de découverte, bien sûr.'),
(91608,'Ha ha ! Apportez-nous un tonneau, $n. Nous allons bien boire ce soir.'),
(91610,'Une belle prise ! Ça va être délicieux une fois cuit.'),
(91611,'Par les esprits, quelle prise ! Chapeau bas, $c. Vous êtes $gun vrai maître:une vraie maîtresse; de la mer.'),
(91688,'Ouais, on est au courant pour les survivants du village.

Fandral nous a donné des instructions précises pour ne pas avoir affaire à eux.

Non, je ne sais pas pourquoi. Fandral dit beaucoup de choses avec lesquelles je ne suis pas d''accord. Non pas que je suive toujours les règles... il m''est arrivé de déposer un peu de nourriture juste à l''extérieur du village quand personne ne regardait.

Mais il ne nous laisse pas les aider à descendre de la montagne. Il ne veut pas qu''ils « interfèrent » avec ce qui se passe ici. Je suppose qu''il a d''autres projets.'),
(91696,'Goma, une de nos matriarches, a ramené son petit à l''abri de la tanière il y a quelques instants. Ton odeur a été partagée, et c''est toi que nous devons remercier pour sa vie.$B$B<Elle lève une patte résolue en signe de confiance.>$B$BPrends ceci. Un cadeau est peu de chose. Une vie, non.'),
(91697,'<L''ancien vous renifle.>

Toi devoir travailler cette odeur. Trop propre. Baies te donnent odeur sucrée.'),
(91724,'On dirait que tout fonctionne correctement. Merci, $n.'),
(91732,'Oh, très joli. Vous voyez cet éclat ? Vraiment, on n''en fait plus des comme ça.'),
(91734,'Ah, alors vous avez été en contact avec Andron, hein ? Eh bien, passons directement aux affaires.'),
(91735,'Ah, alors vous avez été en contact avec Jes''rimon, hein ? Eh bien, passons directement aux affaires.'),
(91736,'La machine verse un liquide clair dans une bouteille...'),
(91737,'Ah, alors vous avez été en contact avec Magatha, hein ? Eh bien, passons directement aux affaires.'),
(91738,'Mes yeux me trompent-ils ? Je n''ai pas vu une goutte de calvados du Tonnerre depuis des mois !$BÇa devrait redonner le sourire aux troupes. Vous avez mes remerciements, $C !'),
(91740,'Nous avons perdu deux membres de la garde la semaine dernière à cause des murlocs, $C. Avec leur chef mort, nous pourrons peut-être commencer à les repousser hors d''Elwynn.'),
(91746,'Alors, vous avez abattu Elmpaw ? Très impressionnant, $n !$B$BLaissez-moi vous donner quelque chose en échange de votre trophée ; je connais quelques collectionneurs qui paieront très cher pour l''avoir sur leur cheminée une fois que je l''aurai préparé.'),
(91751,'Excellent travail pour récupérer ces peaux, $C. Vous avez un vrai talent pour la chasse.'),
(91753,'La théorie et la pratique sont les deux faces d''une même pièce, $n. Souvenez-vous-en.'),
(91754,'Oh, merci ! Je vais tout de suite en faire des cataplasmes pour que Fraxinus se sente mieux.'),
(91755,'Magnifique ! Avec ça, je peux préparer des remèdes pour Fraxinus qui aideront à extraire les toxines qui l''empoisonnent.'),
(91770,'Mmm... hrm... c''est... apaisant.

Mes racines et mes branches sont faibles, mais pour un petit moment, au moins, elles ne souffrent plus.

Peut-être qu''au lieu d''« $gétranger:étrangère; », je pourrais vous appeler « $gami:amie; » ?'),
(91794,'Ha, magnifique. Ces symboles de la Horde, c''est un super moyen de garder tout le monde motivé, et de montrer à l''Alliance qu''elle a intérêt à se rappeler qui est le plus fort !'),
(91858,'C''est Danitha qui vous envoie ? Dans ce cas, je sais déjà pourquoi vous êtes là. Vous venez de mettre les pieds dans un sacré pétrin, $c.'),
(91859,'Je n''aime peut-être pas trop les paladins, mais je dois dire que vous tombez à pic. Mieux vaut avoir de la chance que du talent, je suppose ?'),
(91860,'<Le cadavre devant vous était sans aucun doute celui d''un tauren, et vous voyez qu''il a été copieusement rongé avant d''être jeté sur le bûcher. Vous ne voyez cependant aucune trace de l''elfe qu''on vous a décrite. Peut-être est-elle encore en vie quelque part plus loin dans la forteresse voisine ?$B$BCe sera dangereux, mais il n''y a qu''un moyen d''en être sûr.>'),
(91861,'Vous êtes $gun:une; des Réprouvés, n''est-ce pas ? Pouvez-vous m''aider à me libérer ? $B$BJ''ai bien peur que le temps me soit compté. Je vous en prie, faites vite !'),
(91862,'Merci, $C. Malheureusement, nous ne sommes pas encore hors de danger.'),
(91877,'Loramus a tout à fait raison. Archimonde a été détruit, mais certaines de ses troupes ont survécu. Après la guerre, l''Alliance et la Horde avaient trop d''autres problèmes à régler. Personne n''a pris la peine de vérifier et de se rendre compte que ces créatures malfaisantes ressortaient de l''ombre en rampant.'),
(91881,'Je suis surpris de voir que quelqu''un a bravé les dangers de la montagne pour atteindre Elderwild.

Nous n''avons pas vu d''étranger depuis... je ne sais pas combien de temps. Vous pouvez vous abriter en sécurité derrière nos murs.'),
(91882,'Oui, nous sommes les survivants que vous cherchez. Comme vous le voyez, nous avons été obligés de cohabiter... difficilement.

Une fois la menace d''Archimonde écartée, les vieilles hostilités ont refait surface. L''Alliance et la Horde peuvent coopérer face au Fléau, mais nous n''oublions pas nos anciens conflits, et nous ne pardonnons pas.

C''est la survie qui nous lie, pas l''amitié.'),
(91883,'Merci de m''avoir rendu ma lance. Je suis content d''avoir un meilleur moyen de me défendre contre les Aile-de-ver.

Elle me permet de mieux canaliser mes sorts, alors sans elle, j''avais l''impression qu''il me manquait un morceau de moi-même.

Quel soulagement d''avoir cette lance de nouveau entre mes mains.

Merci, <Class>.'),
(91899,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91900,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91901,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91902,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91903,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91904,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91905,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91906,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91907,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91908,'Merci pour votre travail acharné, $n. Les brigands et les voleurs qui interceptent les routes commerciales se multiplient ces derniers temps. Si vous trouvez d''autres caisses qui traînent, apportez-les ici et nous nous occuperons du reste.$B$BVoici votre paie.'),
(91923,'Avec cette haie monstrueuse taillée, les sous-bois seront moins dangereux ici.

Hyjal refleurira.'),
(91952,'Greta a raison. La destruction d''Archimonde à la fin de la guerre a fait pleuvoir des cendres souillées par la gangrène sur toute la montagne. Je travaille à réhabiliter le paysage, mais les progrès sont lents. La nature finira par reprendre ses droits, mais cela pourrait prendre de nombreuses années.

Malgré tout, c''est bon de savoir qu''il y a encore d''autres gens qui s''en soucient.'),
(92008,'Oui, bien sûr que j''ai la commande de Kaylaena. Je me demandais quand elle viendrait la chercher !

Chaque fois qu''elle fait récupérer une commande, c''est un nouveau visage que je vois faire ses courses ! Qu''est-ce qu''elle mijote encore ? Elle essaie toujours de fabriquer le bibelot parfait pour repousser les voleurs en duel ?'),
(92009,'Hé, vous êtes $grevenu:revenue; en un seul morceau ! Je savais que vous y arriveriez, et cette caisse n''a pas l''air d''avoir souffert !

Laissez-moi m''occuper de ces cellules de mana inversées, je sais combien c''est pénible de les expédier dans un colis. C''est... peut-être pour ça que je repoussais cette corvée depuis si longtemps.'),
(92011,'Vous avez fait bien plus que je ne l''espérais ! C''est superbe ! Qui a besoin de minage et de forge quand on a de bonnes mains pour PRENDRE les choses, tout simplement !

Pendant votre absence, j''ai presque fini les cellules de batterie et fait quelques améliorations pour pouvoir contrôler le lance-glaive depuis cette console. Ça, c''est un transfert de puissance !'),
(92017,'C''est un geste noble, $n. Votre propre révérence, votre volonté et votre but sont déjà liés à ces objets, unis à l''esprit de l''animal. Avec la sagesse du vent liée en eux, cela aidera notre encens à apaiser les airs de la peur et de l''horreur.'),
(92020,'Un carnet de croquis et de notes sur... des lézards géants du cratère d''Un''Goro ?

Franchement, je ne sais pas si quelqu''un a le temps de le lire en ce moment, mais l''auteur a l''œil. Les croquis, surtout, sont utiles et instructifs.

Merci de l''avoir livré. Je veillerai à ce qu''il rejoigne les bibliothèques du savoir druidique sur le monde naturel.'),
(92065,'Les mots me manquent pour exprimer ma gratitude, $n. 

Nos luttes ne s''arrêtent pas là, car il nous faudra beaucoup de temps et de travail pour reconstruire. Il restera sans doute aussi quelques Legashi à mettre en déroute. Mais vous nous avez sauvés du bord de l''extinction.

Les Gueule-noire se souviendront de vous pendant des générations.'),
(92066,'Loués soient les esprits ! Les totems sont intacts. Les Gueule-noire ont beaucoup perdu, mais nos histoires vivront. Merci, $R.'),
(92069,'Bien joué, $n. Merci.'),
(92070,'<La furbolg arrache le collier, en vous remarquant à peine. Le berçant dans une patte, elle passe l''autre sur chaque breloque et se met à marmonner.>

Oh... non. Non. Non ! Nama n''aurait jamais perdu son collier. C''était son préféré. Elle a dû... elle a dû... non.

<Juste avant que ses paroles ne tournent aux sanglots, elle se ressaisit.>

Merci, $R. Mieux vaut connaître la vérité sur le sort de ma petite, je suppose. Mais je vous en prie, laissez-moi maintenant. J''aimerais être seule.'),
(92100,'Vous voyez un fourreau en cuir brodé, bien usé, posé discrètement sur la pierre.'),
(92109,'Oh là là ! Regardez-moi ça ! Vous avez cueilli les herbes vous-même ?$B$BOuah, merci, m''sieur, je vais voir ce que je peux faire avec tout de suite ! Vous voulez regarder ?'),
(92110,'Vous m''avez apporté des yeux de murloc ! Je suis tellement excitée pour ma première VRAIE potion que j''en ai le souffle coupé !$B$BJe suis sortie en douce chercher quelques herbes de plus pendant votre absence et j''ai trouvé des fioles vides en bas. Euh... c''est vous qui ferez le mélange cette fois.$B$B<L''enfant vous regarde mélanger les ingrédients avec enthousiasme, mais elle fronce le nez quand vous ajoutez les yeux. La mixture prend en quelques secondes une teinte orange maladive.>$B$BOuah ! Vous voyez, j''avais raison. Moi, je ne boirais pas ça, mais voici ma recette si vous voulez en refaire. Revenez un de ces jours !'),
(92111,'Oui, je sentais qu''un nouveau visage devait être là. Ni fourrure ni croc, et une odeur toute fraîche à retenir.

<Osi vous renifle d''un air pensif.>'),
(92147,'Après de telles pertes, les Aile-de-ver réfléchiront sûrement à deux fois avant leurs attaques effrontées. J''espère qu''un jour ils se soumettront au jugement d''Aviana et expieront leurs crimes. D''ici là, nous ne tolérerons pas qu''ils vivent.

Restez $gvigilant:vigilante;, $c. Ils resteront sans doute hostiles, surtout maintenant que nous leur avons rendu la monnaie de leur pièce.'),
(92171,'C''est Ketharas qui vous envoie ? Il nous a quittés brusquement et s''est isolé pendant des années. Et voilà qu''il daigne demander l''aide de l''ordre druidique ?

Non, je ne vous renverrai pas. La menace à laquelle vous faites face semble grave, et les druides de la Serre feront leur devoir envers la montagne.'),
(92317,'Ah, c''est parfait. Merci, $n. Je suis impressionné que vous ayez pu rencontrer Marrosis. Il est souvent difficile de converser avec lui. Il a raison : c''est exactement ce qu''il nous fallait.

Une fois ajoutée à notre sort, cette goutte de vie volée devrait renforcer sa capacité à extraire le pouvoir volé, en faisant contrepoids à l''essence de vie que nous avons déjà et aux étranges énergies du bâton.'),
(92335,'Excellent, cette pincée de cendre fournit exactement le lien sympathique qu''il faut pour que cette magie fonctionne. Ça me dérange d''utiliser des restes démoniaques comme ingrédient, mais je peux mettre ça de côté pour le plus grand bien qu''elle peut apporter.

Bien joué, $n.'),
(92346,'Vous avez trouvé un tunnel sous l''arbre-monde ? D''accord, je vous écoute.'),
(92415,'Bien joué, $n. Merci.'),
(92421,'Que ceux qui perdent la grâce de la reine banshee subissent notre justice !

Avec ces pièces, nos frères et sœurs ont l''espoir de voir un autre jour. Vous faites honneur au capitaine Bandarion.'),
(92432,'Je vois que Jacques a réussi à trouver de l''aide.$B$BCe n''est pas vraiment permis, mais nous ne pouvons pas laisser notre fierté repousser des alliés en cette heure désespérée. Ne vous laissez pas tromper par les gardes. La situation est tout sauf sous contrôle.'),
(92433,'Hé, c''est génial ! Merci ! On va bien manger aujourd''hui !

D''habitude, je me contente de réchauffer des steaks de cerf au-dessus d''un seau d''eau. Tenez, je vous donne la recette.'),
(92434,'Ce n''est sûrement pas un hasard si la Horde s''intéresse à ma ville en des temps aussi précaires.$B$BEn fait, je comptais là-dessus. J''ai une proposition à vous faire.'),
(92449,'Nous avons perdu beaucoup des nôtres en essayant de tenir nos positions. Ceci suffira peut-être à progresser pour éliminer leur présence une bonne fois pour toutes.'),
(92459,'Où avez-vous trouvé ceci ? Dans le salon ?$B$B<Le visage de l''archimage Celindra s''assombrit un instant avant qu''elle ne retrouve son calme.>$B$BJe pense qu''il vaut mieux chasser cela de vos pensées, l''ami. Pour l''instant, le Kirin Tor accueille $gun:une; $C aussi compétent que vous. Bienvenue à Dalaran.'),
(92481,'Laissez-moi vous regarder. Oui, je crois que vous ferez $gun jeune:une jeune; $C de valeur. Le pouvoir de l''arcane a décliné chez notre peuple, mais certains cherchent à redécouvrir une grande partie de ce que nous avons perdu au cours des millénaires passés ici, parmi les nuages. Je suis sûre que vous serez à la tête de cette quête sans fin du savoir arcanique, et que vous finirez par nous rendre fiers.$B$BReparlez-moi si vous souhaitez passer à l''étape suivante.'),
(92500,'Le joyau de l''Horizon ! Avec juste un soupçon de sa puissance, nous devrions pouvoir faire descendre la bénédiction d''Aviana sur notre travail.'),
(92519,'Aucune bouteille cassée ? Oui, vous êtes vraiment un meilleur choix pour ça que les larbins de Jorell.

Nous pourrons nous en servir pour soigner les maux de nos patients un moment encore.

Puisque vous avez prouvé que le travail de terrain vous est naturel, je sais que les blessures font partie du métier. Choisissez parmi les fournitures, au moins vous en ferez bon usage.'),
(92533,'Une obscurité vous entoure tant que vous portez ces armes. Je vais vous en décharger et, avec la bénédiction de la Terre-mère, nous aurons peut-être une chance d''inverser cette malfaisance.'),
(92594,'Merci de vous être $goccupé:occupée; de cette végétation envahissante. À en juger par les passagers clandestins collés à vos bottes, vous les avez bien écrasées, en plus !'),
(92609,'Ça ira très bien.'),
(92612,'Il me nomme « vieil ami » dans ce mot ? Elle est bien bonne. Enfin, le vieil ermite ne vous enverrait pas me demander de l''aide si ce n''était pas vraiment urgent. Son orgueil têtu ne le permettrait pas.

<Dendrite examine la branche lumineuse.>

Cette magie... elle est assurément de nature druidique, mais ce cristal ne va pas du tout. Il pue la magie gangrenée.'),
(92743,'Regarde ça ! Regarde-moi ça ! Quelle couronne ! Digne d''un khan... mais portée par Warug. Je suis content.

Es-tu $gprêt:prête; à apprendre la nouvelle arme des Magram contre nos ennemis ?'),
(92745,'Bien joué, $n. Mais je crains que la source du poison se trouve ailleurs...'),
(92747,'Qu''est-ce que c''est que tout ça ?'),
(92748,'Besoin de faire sauter quelque chose ?'),
(92749,'C''est un excellent début ! Maintenant, il faut tout assembler... et ajouter un petit quelque chose en plus...'),
(92750,'Hmm... Vous cherchez quelque chose de précis, c''est ça ?'),
(92751,'Génial, c''est le détonateur qu''il nous faut !'),
(92752,'Je suis content que vous soyez $grevenu:revenue;, $n.'),
(92753,'Alors vous avez trouvé la forge et posé la bombe... il ne reste plus qu''une chose à faire.'),
(92754,'Ah, tu as tenu parole. Le clan Magram n''oubliera jamais ce que tu as fait. Quand nous régnerons sur la Désolace, toi et les tiens serez épargnés par notre colère.'),
(92811,'Une sage décision, $gétranger:étrangère;. Votre générosité ne passera pas inaperçue.'),
(92812,'Je vais les ajouter à notre collection. Notre puissance grandit grâce à vos contributions, mais le chemin est encore long si nous voulons l''emporter sur le clan Magram.'),
(92817,'Hm. Je suppose que je n''ai pas été assez précis dans ma demande. Il y a peut-être encore quelque chose à apprendre en étudiant ceci.

Quoi qu''il en soit, vous continuez à aider les Gelkis, alors j''informerai les autres de votre aide.'),
(92819,'Je ne sais pas quoi dire, $n. Penser que Hurlevent ferait passer ses ambitions militaires avant le gagne-pain de son peuple...'),
(92834,'Le Haut ordre se targue de son pragmatisme et de sa logique, et la logique veut qu''éviter le conflit et les pertes humaines soit l''option la plus prudente dans la plupart des situations.

<Les yeux d''Elaadrin se mettent à luire et à crépiter d''énergie arcanique.>

... mais le culte a pris notre prudence pour de la faiblesse, et il n''est pas du tout prêt à payer le prix de cette erreur.'),
(92841,'Bien joué, $n. Merci.'),
(92842,'Avec le recul, venir ici était sans doute une mauvaise idée.'),
(92844,'<Orgrul commence à compter les os, mais se met à sauter des nombres quand ils passent à deux chiffres et finit par perdre le compte. Il recommence, mais vous jette un regard noir en plein milieu quand votre visage se crispe en l''observant.>

Bah. Je les compterai plus tard. Ça a l''air suffisant. Tu as intérêt à ne pas me tromper.

Je vais les garder.'),
(92846,'Bwahaha, j''ai entendu leurs cris d''ici !

Les Gelkis devraient apprendre à massacrer eux-mêmes ceux des leurs qui trahissent leur héritage. S''ils ne le font pas, c''est à nous de nettoyer leurs saletés, et je ne suis pas ici pour faire le ménage derrière un clan inférieur.

Si tu en vois d''autres, éteins bien la lumière dans leurs yeux. Gelkis un jour, Gelkis toujours.'),
(92847,'Seulement trois ? Hmmph, Warug est pingre comme toujours. Laisse-moi un moment pour fabriquer les bâtons.

J''en prendrai un. Le deuxième ira au nécrokhan qui patrouille le long du goulet vers les ruines elfiques.

Le troisième est pour toi. Tu fais partie de cette guerre, maintenant plus que jamais.'),
(92858,'Je vois ; bien joué.$B $BComme promis, je vous accorde volontiers cette récompense. Vous avez rendu un grand service à tout Féralas.'),
(92859,'D''accord, je vais mélanger tout ça et vous pourrez l''essayer !

Maintenant, souvenez-vous : ça ne marchera qu''au Berceau-de-l''Hiver. Et ce n''est pas une invisibilité parfaite, alors ne vous approchez pas trop !

Quoi, vous pensiez que j''allais l''essayer moi-même ? J''ai une boutique à faire tourner !

Si ça marche, j''ajouterai votre nom en petits caractères ! Sinon... eh bien, je garderai un bon souvenir de vous. Bonne chance !'),
(92860,'Je suis désolé d''apprendre ce qui est arrivé à Belathaan. C''était en fait mon cousin, et c''était un bon mage et un fidèle serviteur de Zephras. Nous le vengerons.$B$BVous semblez $gimpatient:impatiente; de nous aider tout de suite. Venez, parlons plus en détail de la situation actuelle.'),
(92872,'Les torches de cette salle ont brûlé plus vivement quand vous avez jeté cette petite bourse dans la mer, et c''est ainsi que nous savons que vous avez fidèlement accompli les rites simples mais importants qu''on vous avait confiés.'),
(92878,'<Blaise laisse échapper un rire gargouillant ; le son vient de son cou. Il range le sabot de Namida dans son sac avant de griffonner une nouvelle ligne sous son premier message.>

Bien fait pour elle !'),
(92893,'Bien joué, $n. Merci.'),
(92914,'Apprendre que le cristal du temple brille vivement m''ôte un poids immense des épaules. J''avais peur que les centaures aient aussi pénétré dans l''enceinte du temple. Il semble que ce qui s''y trouve continue de les rebuter.

Quant aux autres pylônes, si des élémentaires veillent encore sur eux, ils peuvent tout à fait être restaurés.

J''espère que les habitants du temple ne vous ont pas $geffrayé:effrayée;. Ils sont plutôt amicaux, simplement amers. Amers, et on les comprend.'),
(92960,'Des spécimens fascinants. Plus ils sont proches les uns des autres, plus ils bourdonnent fort. Comme s''ils s''attiraient. Il est sans doute dangereux de les mêler à d''autres objets ou énergies magiques, mais on pourra peut-être en faire quelque chose seuls.

Regardons-les de plus près.'),
(93016,'J''espère que cette explication a dissipé les inquiétudes que vous auriez pu avoir, $n. Comme vous le voyez, je n''agissais pas avec de mauvaises intentions, et si je n''ai pas bien expliqué la situation dès le départ, c''est uniquement par enthousiasme à l''idée de voir de nouveau briller les cristaux.

J''ai hâte de retourner au temple de Shen''dralas, même s''il me faudra peut-être un certain temps pour trouver le courage de parler aux Shen''dralar qui s''y trouvent.

Vous, en revanche...'),
(93034,'Voici la vallée des Ossements. Maudite à jamais, un lieu sur lequel même le grand Theradras ne sourirait pas. Aucun clan n''avait osé y poser le sabot depuis des générations, et pourtant les Magram semblent l''avoir revendiquée !$B$BJe suis mal entraîné et mal équipé pour le combat ; ces arches sont la limite où j''irai. Toi, $n, tu dois combattre au nom des Gelkis.$B$BTu as beaucoup fait pour nous, mais ton travail ne fait que commencer.'),
(93037,'<Nerlokh vous prend vivement l''étoffe et les accessoires, et son visage se glace. Après en avoir examiné seulement quelques-uns, il met le reste de côté.>$B$B$n. Ces nécromanciens mineurs sont des Gelkis.$B$BJe comprends maintenant pourquoi notre clan semble perdre des membres plus souvent que nos escarmouches ne le laisseraient penser. Certains d''entre nous font défection, sans doute pour impressionner les Magram.$B$BNotre clan est en train de perdre cette guerre.'),
(93041,'<Uthek a écouté votre explication d''un air sceptique, jusqu''à ce que vous présentiez les preuves matérielles.>

J''avais remarqué que nos effectifs diminuaient, $N, mais jamais je ne me serais attendu à ça ! La nécromancie... maniée sans vergogne par ces infâmes Magram. Et j''apprends maintenant que mon clan y est mêlé lui aussi ?

<Uthek crache, à peine à côté de vous.>

Je parlerai au khan. Pour l''instant, prépare-toi à retourner en première ligne.'),
(93044,'Je suis reconnaissant que Mulara ait pu venir à notre aide. Je savais qu''elle essaierait de nous aider, mais je craignais qu''elle n''ait pas de cristaux à céder.$B$BPrends un moment pour te vider l''esprit. Je t''expliquerai bientôt mon plan.'),
(93062,'C''est un poids en moins sur mes épaules de savoir que tu as rendu la paix à tant de corps.$B$BToute ma vie, je m''attendais à ce que nos guerres de clans finissent inévitablement dans la brutalité et le sang. Jamais je n''aurais imaginé regarder la mort en face, et la voir me regarder en retour.$B$BMerci encore, $n.'),
(93066,'Je suis désolé que tu aies fait tout ce chemin, $gétranger:étrangère;, mais on n''a pas besoin de toi sur le front magram. Tu m''as déjà assez distrait pour retarder notre travail.$B$BRetourne voir Orgrul et dis-lui...$B$BÀ la réflexion, j''ai bien quelque chose pour $gun soldat jetable:une soldate jetable; comme toi. Ce sera rapide, pour le meilleur ou pour le pire.'),
(93072,'Mes éclaireurs m''ont déjà rapporté ton succès. Maintenant, nous pourrons peut-être poursuivre notre entraînement en paix. Les Gelkis doivent apprendre que cet endroit, et la Désolace, appartiennent aux centaures de sang magram.$B$BSi tu vois des traînards, coupe-leur la tête aussi. Ils devraient avoir peur de mettre un sabot hors de leur petit taudis.$B$BQui nous appartiendra aussi, un jour prochain.'),
(93089,'Je suis heureux d''apprendre que nous avons la bénédiction du haut-ancien Chantelombre pour notre expédition. Maintenant que le culte a été vaincu et que les préparatifs sont faits, je pense que le moment est enfin venu.$B$BAnsirem a travaillé avec ardeur pour nous aider à établir un transport stable en fend-le-ciel entre la cité de Dalaran et l''île de Zephras. Nous avons fait autant de tests que possible, et le moment est venu pour notre avant-garde de partir.'),
(93125,'Rokren, oui ! Nous avons brièvement parlé quand il est passé. Je suis reconnaissant qu''il soit sain et sauf.$B$BEntre les autres Gelkis que tu as sauvés et Rokren, je sens renaître en moi l''espoir et le courage. Les vrais effectifs de notre clan sont plus élevés que nous le pensions, et tant de « parias » ici étaient des Gelkis attirés au-dehors et retenus contre leur gré.$B$BLes Gelkis ont une chance de survivre à tout ça, $n.'),
(93128,'Le khan Jehn a été tué !?$B$BJe n''y crois pas. Je ne peux pas y croire. C''était effronté ! Insensé ! Nerlokh n''avait aucune autorité pour proposer une telle attaque !$B$BEt pourtant, si tu dis la vérité, je ne peux nier que la défaite de Jehn augure bien de l''avenir de notre clan. Un nouveau khan prendra bientôt sa place, mais nous avons le temps de préparer notre prochain coup.$B$BJe parlerai à notre khan. Pour l''instant, ton travail ici est terminé. Savoure la victoire d''aujourd''hui, mais ne tente pas davantage le destin.'),
(93176,'Ils sont tout simplement ravissants ! Regardez les pattes avant de celui-ci ! La couleur de la carapace de celui-là ! Oh, et les mandibules de celui-ci !

Je ne vous aurais pas cru $gentomologiste:entomologiste;, mais vous avez l''œil.

Tenez, prenez ceci. Je crois qu''il vous a pris en affection, et j''ai déjà répertorié cette espèce en particulier.

Maintenant, si vous voulez bien m''excuser, je dois retourner à mes recherches. Vous m''avez donné beaucoup à étudier !'),
(93197,'Alors, toutes les dernières nouvelles de la montagne ! Je vais mettre ça au courrier et l''envoyer aux bonnes personnes.

En attendant, puisque vous êtes là...'),
(93224,'Je ne suis pas un centaure, mais ça m''a l''air d''un lot de totems suffisant. À leur place, je serais ravi qu''on m''offre ça. J''ai même réussi à en obtenir quelques autres pendant votre absence.$B$BParlez-moi quand vous serez $gprêt:prête; à faire la livraison ; je vous fais confiance pour faire le bon choix quant au clan que nous soutiendrons.'),
(93225,'Ils sont magnifiques ; j''avais sous-estimé la créativité des centaures. Je n''aurais jamais imaginé qu''une race aussi pleine de brutalité et de cruauté puisse apprécier des histoires racontées par des sculptures.$B$BJe suppose qu''il faut bien moins d''efforts pour les apprécier que pour les sculpter. Je reformule : je n''aurais jamais imaginé les centaures assez patients pour sculpter autant de récits dans le bois. Où trouvent-ils le bois, d''ailleurs ?$B$BQuoi qu''il en soit, parlez-moi quand vous serez $gprêt:prête; à faire votre livraison.'),
(93226,'<Les yeux de Gorhak s''écarquillent quand vous lui présentez le lot de totems sculptés, mais il fronce les sourcils en relevant les yeux vers vous.>

Je ne suis pas un imbécile, $gétranger:étrangère;. Ce don n''est pas sans raison. Tu veux quelque chose, de moi ou de notre clan. Je ne sais pas quoi.

<D''un seul revers de main, l''intendant s''empare du sac.>

Et aujourd''hui, peu m''importe ton arrière-pensée.

Bienvenue au village Magram, $gétranger:étrangère;.'),
(93227,'<Molkar jette un œil dans le sac. Un sourire en coin étire ses lèvres, qui ne s''interrompt qu''un bref instant quand il aperçoit un totem manifestement faux. Il fait semblant de ne pas le voir.>$B$BJe ne sais pas ce qui a poussé $gun étranger:une étrangère; à offrir un tel présent à notre clan. C''est une aubaine pour notre peuple, car le clan Magram s''est montré particulièrement féroce ces derniers temps.$B$BTu n''as plus besoin de marcher sur des œufs dans notre village. J''informerai Uthek, qui parlera au khan.'),
(93269,'Ah, vous revenez avec du courrier de l''étranger ! Je veillerai à ce qu''il soit distribué aux bonnes personnes. Merci beaucoup.

Nous sommes tous tellement occupés par les problèmes d''ici que personne n''a le temps de s''occuper des détails ordinaires !'),
(93341,'<Mithera écoute en silence votre explication de la situation.>

Le piédestal est vide ? Mon collier a... disparu ?

<Une grande tristesse envahit son visage.>

J''aurais dû m''en douter. Les huranes et les centaures ravagent ces terres depuis si peu de temps, mais les dégâts qu''ils ont déjà causés sont incommensurables.

$n, même si la magie a quitté le collier, je garde l''espoir de le récupérer. Accepteriez-vous de m''aider ?'),
(93362,'Je pense que les jardins finiront par refleurir magnifiquement. Ces fleurs que vous avez coupées aujourd''hui se rendront à la terre. Cela prendra peut-être du temps, peut-être quelques générations, mais un jour ils seront restaurés.$B$BVous avez fait une très bonne action, $n. Vous avez ma gratitude personnelle.'),
(93394,'C''est remarquable de voir que la puissance des pylônes brûle de nouveau avec éclat. Je suis surpris de ne pas l''avoir remarqué avant votre arrivée. Je commençais à penser que celui-ci connaîtrait bientôt le même sort, et que nous serions perdus dans les limbes du temps.

Merci de nous avoir pleinement reliés à Shen''dralas. Essayez de rencontrer certains de nos habitants. Ils se méfieront peut-être de vous, mais ça passera.'),
(93404,'<Les flammes qui consumaient la forme fantomatique de l''arbre se sont éteintes. Pourtant, son regard reste creux. Il lui faut plusieurs instants d''immobilité avant de remarquer votre présence.>

Mon tourment a pris fin. La paix approche.

Pas le temps pour les adieux. Pas le temps d''attendre ceux qui m''ont oublié.

$GVoyageur:Voyageuse;, j''ai une dernière chose à dire. Un dernier espoir pour votre quête.'),
(93406,'Hé, vous avez retrouvé tout le courrier disparu !'),
(93407,'Avec ces graines, nous pourrons faire pousser une défense plus solide.'),
(93422,'$n, ceci aurait été très préjudiciable à nos efforts de ralliement contre le Roi sauvage s''il avait été livré ! Nous tirerons le peu que nous pourrons de ce message et nous informerons nos druides. Merci.'),
(93429,'Merci d''avoir assuré la sécurité du Havre, et d''avoir gardé nos mains propres du sang des nôtres.'),
(93430,'C''est bien lui ! Oh, merci, $r. Revenez un de ces jours et je vous donnerai une part de ma pêche !'),
(93443,'Où avez-vous dit avoir trouvé ça ? Je suis surpris que vous soyez encore $gentier:entière;. Merci, gamin.$B$BVous savez, si vous avez l''habitude de rendre service, je parie que plein de gens par ici auront du travail pour vous. Pourquoi ne pas rester un peu dans le coin ?'),
(93444,'Le ciel et les collines seront bien plus sûrs maintenant. Merci, $n. Nous souffrons de ce venin depuis trop longtemps.'),
(93464,'Bien joué, $n. Merci.'),
(93521,'Voilà qui explique beaucoup de choses. Les notes de Ve''han décrivent comment le Roi sauvage a négocié un accord avec les démonistes du Règne cendré. Il a combiné leurs prisons d''âmes avec sa magie druidique pour piéger les dieux sauvages et siphonner leur puissance.$B$BVe''han semble avoir essayé d''imiter cette magie pour lui-même. Si ce dont nous avons été témoins n''était qu''une imitation maladroite, je frémis en pensant à ce dont le véritable architecte de cette magie pourrait être capable.'),
(93546,'Ouah, quelle récolte ! Vous êtes d''une aide formidable pour quelqu''un qui doit gaspiller un tiers de sa vie à dormir. Où trouvez-vous le temps d''aider un inconnu ?

Ah, une récompense ? Vous vous attendiez à une récompense ?

Non, je ne crois pas être tout à fait prêt à vous en offrir une pour l''instant.'),
(93568,'Ceci appartenait à Dahlia, ma meilleure amie et ma féline préférée. Dahlia... je n''ai jamais été inventive pour les noms. Mais ça lui allait bien, c''était une fleur éclatante et épanouie dans ma vie.$B$BSon origine n''a rien de très palpitant. Je passais près de quelques dahlias dans le jardin quand ce petit chaton m''a sauté dessus ! D''une menace si joueuse. Elle m''a suivie jusqu''au temple et... voilà !$B$BPas besoin de rester pendant que je me remémore tout ça. Voici quelque chose pour votre peine ; merci d''avoir fait ressurgir de vieux souvenirs.'),
(93574,'<Les yeux de l''huran filent vers la carapace qui dépasse de votre sac à dos. Il renifle une fois. Deux fois. Trois fois même, avant de retirer sa lame.>$B$BGros Ver mort ?$B$BGros Ver creuser à travers terre Hérisse-dos. Manger nos morts. Dévorer nos petits.$B$BGros Ver mort. Grand Mort-vivant héros des Hérisse-dos. Grand Mort-vivant autorisé en terre huran. Pour l''instant.$B$BQuoi Grand Mort-vivant vouloir ?'),
(93584,'Quel gâchis. Des druides obligés de combattre d''autres druides... Je n''aurais jamais cru qu''on en arriverait là.

Espérons qu''on pourra régler tout ça bientôt.'),
(93594,'Il est trop tard. Pour ces jardins.$B$BJe suis le dernier gardien de ma génération. Sans le don, personne d''autre ne peut prendre ma place.$B$BLes mauvaises herbes ont envahi la terre. Les fleurs sont agitées. Les arbres dépérissent.$B$B<Woodwyrd se tourne lentement vers l''ancien colossal qui illumine le ciel de son feu sans fin.>'),
(93601,'Grand Mort-vivant vouloir collier ? Eh bien, Grand Mort-vivant pas pouvoir avoir !$B$BTisse-épines avoir besoin collier. Terre plus morte que morte. Épines pas pousser sans collier ! Centaures passer là où épines pas pousser. Voir problème, ou Grand Mort-vivant aveugle ?$B$B<Kog''thug interrompt son discours condescendant et renifle d''un air pensif.>$B$BKog''thug avoir idée. Vouloir échanger ?'),
(93604,'<Le visage de l''huran s''est illuminé dès qu''il a aperçu les fioles remplies de sang. Son émotion était si intense qu''elle a fait glisser le casque posé de travers sur son front.>

Sang d''Agamaggan ! Toi l''avoir !

... Kog''thug s''attendre à toi mourir. Pas s''attendre à retour. $GGrand:Grande; $r mettre Kog''thug dans situation compliquée.'),
(93606,'Je vois. Kog''thug jamais dire pardon en face. Toujours envoyer quelqu''un parler pour lui. Ces fleurs viennent de lui ? Ou Kog''thug t''a aussi envoyé les chercher ?$B$B<Quolga écoute votre explication un peu trop honnête de la situation. La tisse-épines n''est pas du tout amusée par les faits et pousse un soupir.>$B$BStupide sanglier.$B$BCe bibelot n''a plus de pouvoir depuis des semaines et ne nous sert plus à rien. $B$BIl est à toi maintenant. Laisse le sang. Garde les fleurs.$B$BVa-t''en.'),
(93609,'C''est le collier de ma fille ? Oh, $n... je m''attendais au pire.

Vous dites que les huranes l''avaient ? Je suis vraiment surprise qu''ils en aient pris si bien soin. Mais...

Je ne sens plus la magie qu''il renfermait. C''est une terrible nouvelle, $n, mais nous pouvons y remédier. Pour l''instant, je dois réfléchir à nos options... et rassembler mes émotions.

<Mithera examine le collier, au bord des larmes, mais se ressaisit vite.>

Revenez me voir plus tard. Pour l''instant, j''ai besoin de temps pour réfléchir.'),
(93615,'Ah, les petits sont turbulents et curieux. Étant nés de la magie sauvage, ils n''ont pas non plus l''instinct de peur des créatures mortelles, ce qui rend leur éducation... délicate. Bientôt, ils dormiront, et rêveront, puis ils feront de nouveau des bêtises.$B$BEn signe de mon estime, je vous offre cette griffe tombée. Gardez-en des souvenirs bien aiguisés.'),
(93617,'Assez ! Vous avez prouvé que les miens et moi ne faisons pas le poids face à votre brutalité.

Vous cherchez à nous renvoyer à nos vies timides et à nos morts violentes ? Soit. Mais ceci est MON domaine, et même si vous avez montré que vous n''avez aucun mal à blesser les miens, vous n''êtes pas $gle bienvenu:la bienvenue; pour en faire ouvertement vos proies. Vous feriez mieux de quitter cet endroit, $gmortel:mortelle;.

Allez donc, filez retrouver votre maîtresse aux plumes sombres. Dites-lui que nous céderons... pour l''instant.'),
(93644,'Mon journal ? Certainement pas, il a été perdu il y a des siècles.

<Mordent récupère le tome sale et examine la couverture. Il hausse les sourcils, surpris, mais son visage retombe quand il l''ouvre.>

Vous avez bel et bien trouvé mon journal, mais hélas, tout ce que j''avais écrit a disparu. Je n''ai pas oublié ce qu''il contenait, mais je ne souhaite pas en dire un mot à voix haute.

Si ses pages ont elles aussi survécu d''une façon ou d''une autre, vous avez ma permission d''essayer de le restaurer.'),
(93678,'<Magtoor commence à étudier les notes avec attention.>$B$BC''est très éclairant. Mais cette sphère de draenéthyste dont parlent ces notes, je ne l''ai jamais vue moi-même. J''imagine qu''on ne pourrait pas en trouver dans un endroit pareil, de toute façon.$B$BSi nos simples éclats font déjà tant pour nous, je me demande ce que nous pourrions faire avec un objet d''une puissance bien plus grande. Peut-être qu''en trouvant cette sphère, nous trouverions aussi le salut.$B$BIl y a beaucoup à étudier et à méditer ici. Il se passera peut-être un moment avant que nous nous reparlions. D''ici là, je vous remercie profondément.'),
(93679,'Alors, il y a un autre des nôtres qui cherche lui aussi une sphère de draenéthyste ? Voilà qui est très curieux...'),
(93680,'Une clé des égouts ? Eh bien, heureusement que ce n''est pas moi qui m''en servirai.$B$BMais nous avons du travail avant de pouvoir l''utiliser sans danger.'),
(93759,'Merveilleux. Profitons de ce que la nature a à offrir.'),
(93773,'C''est terrible. Pourquoi un druide ferait-il ça à un dieu sauvage ?

Quant à ce « Pacte »... j''ai entendu des rumeurs sur un groupe de druides apostats qui se sont séparés du Cercle. Le Pacte de Noirépine, ils s''appellent... mais je n''aurais jamais imaginé qu''ils seraient capables d''une chose pareille.

C''est terrible. Vraiment terrible.'),
(93786,'Bien joué, $n. Merci.'),
(93787,'Ça sent la terre et la racine, hein ? Pas agréable, mais on fait ce qu''il faut pour survivre.

Jeter ça dans un chaudron bouillant avec du poisson et de l''herbe sauvage fait reculer la faim comme de lâches chiens d''humains.'),
(93788,'Bien joué, $n. Merci.'),
(93791,'Ah, vous devez être $n ? C''est encourageant de voir de jeunes mages désireux d''apprendre nos traditions et notre histoire. Venez, je vais vous expliquer les prochaines étapes de la fabrication de votre focalisateur de sorts.'),
(93797,'Merci, $n. Je sens en effet dans ce rameau les énergies élémentaires qui attendent d''être exploitées par ceux qui ont le don de le faire. Ce sera un excellent focalisateur de sorts.$B$BCette branche vous a-t-elle chanté, peut-être ? Il arrive souvent que ce soit la branche qui choisisse $gle:la; $C, et pas l''inverse.'),
(93825,'<Suma Crin-de-mousse inspire lentement.>

C''est de la mousse saine et vigoureuse.'),
(93826,'La forêt dort maintenant.'),
(93827,'Tu apportes les gemmes des sorcières du ciel. Bien. Leur tempête va s''apaiser, et nos protections tiendront.'),
(93830,'<Fennar renifle fortement l''outre.> Ahh, merci, $gbon ami:bonne amie;. Comme tu vois, même une seule outre, c''est beaucoup à partager pour notre petite source.'),
(93831,'<Osi en met aussitôt une dans sa bouche.> Tu en as trouvé des mûres ! Merci, je vais commencer à faire de la confiture.'),
(93832,'Une pierre tombe une dernière fois, alors. Merci, $gami:amie; des ours.'),
(93833,'Beau plumage, et tu n''as pas abîmé leurs corps, en plus. Tu montres de la sincérité, $gjeune:jeune;.'),
(93834,'Dégoûtant. Miam !'),
(93835,'J''ai envoyé quelques-uns de nos derniers mages s''assurer que Valennia et ses forces avaient pu s''échapper elles aussi. Elle devrait se reposer à la résidence du haut-ancien Chantelombre à présent.$B$BAnsirem a dû retourner sur Azeroth, mais lui et moi avons discuté des prochaines étapes pour le Haut ordre avant son départ. Nous avons survécu à cette journée, mais Zephras est désormais dangereusement vulnérable et nous devons préparer la suite.'),
(93848,'Je suis soulagé de savoir que la magie que nous avons créée a été efficace. Il semble que ce « vieux-roc » avait encore au moins un peu de magie utile en lui. J''examinerai aussi l''offre de Tiala... peut-être. 

Nous avons fait du bon travail ensemble, et j''espère que vous n''oublierez pas cette leçon : la nature sauvage est généreuse et belle, et elle mérite d''être protégée.

Je vous offre un dernier présent, un souvenir du temps passé ensemble.'),
(93862,'Encore une livraison réussie, je vois. Tout semble en ordre, et le destinataire a même signé et daté l''étiquette !$B$BTravail fantastique, $n. Vous auriez déjà dû être correctement $gpayé:payée; lors de votre première livraison, mais voici un pourboire en guise de remerciement personnel. Les conteneurs d''expédition solides peuvent coûter cher, alors je suis content de partager un peu de l''économie avec quelqu''un d''assez consciencieux pour les rapporter en bon état.'),
(93925,'Merci, toi aux jambes solides. Tes efforts seront connus dans ma tribu, $n !

Sache-le : je prendrai les perles tant qu''il y en aura besoin.'),
(93928,'(PH) Merci !'),
(93952,'Tu apportes espoir à notre tribu. Chance d''être amis est claire. Merci, avec ton aide les arbres peuvent rester grands et forts.'),
(93971,'Ces porcs d''humains croient que ces terres leur appartiennent.$B$B<Krom''rosh pousse un grognement sourd.>$B$BPatrouilles renforcées à l''ouest. Mentions de renforts contre la menace croissante des cultistes. Tu as bien travaillé, $n.'),
(93976,'Bien joué, $n. Merci.'),
(94007,'Je suis très heureux que vous soyez $gvenu:venue;. Venez, commençons.'),
(94212,'Je l''avoue, je m''attendais à ce que les vents traîtres des hautes terres réduisent cette lettre en lambeaux. Je n''aurais pas imaginé que quelqu''un verrait ma modeste demande, et encore moins me la livrerait en main propre.$B$BVos efforts sont gentils et admirables, $R. Je m''en servirai pour aider ma méditation.$B$BN''hésitez pas à rester partager une histoire ou deux de vos voyages. J''apprécie la compagnie.'),
(94213,'Ah, c''est la potion que j''ai demandée ?$B$B<L''elfe prend respectueusement la fiole que vous lui tendez.>$B$BVotre arrivée tombe à point, et votre générosité est profondément appréciée. J''accepte ceci, et vous offre un petit gage de ma gratitude.$B$BMerci, puissions-nous nous revoir.'),
(94214,'Mais bon, quand on honore une commande urgente comme celle-ci, je ne peux pas vous reprocher de vouloir en tirer profit.$B$BTenez, mon pote. Merci d''avoir dépanné un gobelin avec des potions de protection contre l''ombre dont il avait bien besoin. Vous avez VU ce qui se passe par ici ?'),
(94215,'<Vous ne perdez pas de temps et offrez à la masse qui se tortille la potion de liberté d''action demandée. Elle semble soit ignorer votre présence, soit incapable de prendre l''objet.$B$BUne poignée de pièces est éparpillée juste à côté du cocon. Vous pouvez décider de laisser la potion là et de prendre les pièces pour vous. Dans ce cas, la nature fera sûrement son œuvre.>'),
(94216,'<Ziz continue de parler à voix basse.>$B$BJe vais pas te raconter toute l''histoire de comment j''en suis arrivé là, mais voilà un conseil.$B$BParfois, pour impressionner ton nouveau patron, il suffit de t''attribuer le travail de quelqu''un d''autre. Alors tu vas me donner l''élixir, et moi je vais raconter tout le sang, la sueur et les larmes que j''ai versés pour le préparer.$B$BC''est un nouveau boulot, d''accord ? Faut que je fasse bonne impression !'),
(94217,'Exactement ce qu''a commandé Petit John Mithril !$B$BVoilà ta monnaie. À ta place, je la serrerais contre ma poitrine en filant d''ici ; les combattants de l''arène ont autant soif de richesses que de sang !'),
(94219,'Les potions de respiration aquatique sont indispensables si vous comptez camper ici pendant les nuits pluvieuses. J''ai tendance à faire mes siestes sous ce pont là-bas, mais parfois le dessous est inondé.$B$BMaintenant, je peux dormir tranquille en sachant que mes cauchemars de noyade ne sont que des cauchemars.$B$BEn y repensant, j''aurais sans doute dû en commander pour les revendre...'),
(94220,'Oh, vous me livrez ma dague ? Ha, je suppose que ma menace sonnait plutôt creux, hein ?$B$BJe dois rester en état d''alerte vu mes fonctions ici, surtout avec d''aut... hum, l''infâme Syndicat qui rôde ailleurs par ici.$B$BAuriez-vous l''amabilité de me remettre la lame, maintenant ? Je dois retourner à ma tâche.'),
(94221,'Ah, le bâtonnet en or que j''avais demandé. Je ne m''attendais pas à ce qu''il arrive. J''envisageais de retourner à Forgefer pour en acheter un à l''hôtel des ventes. Vous m''avez épargné un voyage, ce dont mes vieux pieds vous remercient grandement.$B$BJe ne sais pas encore comment m''en servir pour communier avec les pierres de lien, ni même si c''est possible, mais je soupçonne qu''il me rapproche d''un pas.$B$BDans le pire des cas, eh bien, je suis content d''avoir une nouvelle canne.'),
(94224,'Ouah. Vous êtes $gvenu:venue; bien $gpréparé:préparée; ! J''espère que cette masse est pour moi, à moins que vous comptiez faire TOUT le combat.'),
(94225,'Ce sont les jambières que j''ai commandées, hein ? « Trois à cinq jours ouvrables », qu''ils disaient. Plutôt trois à cinq MOIS ouvrables !$B$BJ''ai passé cette commande quand je travaillais pour la KapitalRisk là-bas et, laissez-moi vous dire, ce partenariat est bien terminé, alors on peut considérer cette commande comme expirée.$B$BPourquoi vous ne partez pas ? Pff, d''accord ! Voilà votre paiement.'),
(94226,'Mmph. Il semble y avoir eu une grave erreur de traduction. Je n''ai pas demandé de gantelets en fer vert ; j''ai expressément demandé des poings américains en fer vert.$B$B<MacKinley fait mine de vous décocher un uppercut, s''arrêtant à une distance faible mais calculée de votre mâchoire.>$B$BDe toute façon, ceux-là mettront quelqu''un K.-O. Je suppose que je peux m''en servir en attendant un remplacement.$B$BVoici votre paiement. Oh, vous vous attendiez à plus ? Eh bien, moi aussi.'),
(94228,'Enfin ! Ça fait des jours que je patauge dans les Paluns avec les pieds trempés !$B$BJ''espère qu''elles ne rouillent pas facilement non plus. Je vous fais confiance pour savoir ce que vous faites.'),
(94229,'Oh. Oh ! C''est vous $gl''ingénieur:l''ingénieure; ? Je suppose qu''au minimum, vous êtes $gle livreur:la livreuse; en tout cas.$B$BDonnez-moi la longue-vue, je vous prie. J''ai peu de temps et beaucoup de choses à inspecter.'),
(94230,'Le mouton explosif ? Il est un peu plus petit que ce que j''espérais, mais...$B$B<Elle tend la main pour le prendre, puis le retire prudemment de vos bras. Il ne lui faut pas longtemps pour le poser délicatement.>$B$BJ''espère qu''il fera assez de dégâts pour en effrayer quelques-uns...'),
(94232,'Je ne sais pas à quoi je m''attendais en commandant un appareil pour dissiper les malédictions, mais ce recombo... recambo... pff, ce petit machin-chose, c''est sûrement pas ça !$B$BÉcoutez, je sais combien la procédure de remboursement est compliquée et je n''ai PAS le temps pour ça. C''est bien plus simple pour nous deux que je vous en débarrasse, et je serai plus précis pour ma prochaine commande.$B$BPour notre bien à tous les deux, espérons que vous ne raterez pas celle-là aussi !'),
(94234,'Mes nouvelles lunettes d''ombre !$B$B<Sans un mot de plus, le gobelin vous lance une poignée de pièces d''une main tandis que l''autre vous arrache l''objet. La transaction est conclue et son attention ailleurs avant que vous ayez eu le temps de comprendre ce qui s''était passé.>'),
(94235,'On dirait qu''on a de la chance, la télécommande est arrivée ! On dirait que vous l''avez pré-calibrée pour nous, ce qui, je l''avoue, n''est pas idéal dans ce cas.$B$BJe devrais pouvoir faire de la rétro-ingénierie en un rien de temps. Ensuite, peut-être, j''espère, je pourrai prendre une pause bien méritée. J''ai l''impression de tripoter les commandes de ce téléporteur depuis des mois !'),
(94236,'Hé, voilà la bombe que j''ai commandée !$B$BEnfin, une d''entre elles. Il me fallait un assortiment ! Vous savez, assez pour tester l''efficacité de chacune ET en garder quelques-unes pour moi !$B$BBon, peu importe. Voilà une part de votre part ; je vous donnerai le reste quand vous m''apporterez MA commande complète !'),
(94237,'Je suis content que vous soyez $garrivé:arrivée; à ce moment-là. Quelques orcs Gueule-de-dragon sont passés en trombe l''autre jour et m''ont regardé de travers.$B$BJe suis tombé à court de munitions en venant ici. C''est la moitié de la raison pour laquelle je n''ai pas encore quitté cet endroit misérable !$B$BL''autre moitié, c''est que j''ai encore des profits à faire.$B$B<Kixxle se frotte les mains avec avidité.>'),
(94238,'Quoi ça ? Ça la balle que moi rêver ?$B$BToi, $R, donner balle à moi ?$B$B<Sos''mol s''interrompt, les larmes aux yeux.>$B$BÇa plus beau jour de vie d''ogre... Ça tellement plus important que... euh... c''était quoi l''autre chose que moi vouloir ?$B$BPas se rappeler. Balle plus important maintenant.$B$BMerci !!'),
(94239,'Oh ! Le pantalon ? Ah, j''ai réalisé peu après avoir écrit ceci qu''il me fallait un ensemble de vêtements complet, salopette neuve comprise.$B$BSi ça peut vous faire partir, je suppose que je dois honorer la demande. Après tout, vous avez fait un voyage pénible pour me trouver.$B$BPrenez ceci, et maintenant, s''il vous plaît...$B$B<Elle fait un geste poli mais ferme pour vous chasser.>'),
(94240,'<Murache montre du geste le bas de la colline, vers le lac envahi de créatures végétales monstrueuses.>$B$BCes bêtes sont fascinantes. Je les observe depuis quelques jours. Je crois qu''elles ont beaucoup à nous apprendre sur l''herboristerie et les techniques agricoles. Les gants que vous avez apportés semblent parfaits pour la tâche ; j''ai essayé une fois de les manipuler à mains nues et j''ai passé des heures à m''enlever des épines des doigts.$B$BSi je découvre quelque chose d''intéressant, vous serez $gle premier:la première; à le savoir, l''ami.'),
(94242,'Oui, bien. J''apprécie la qualité du travail et la rapidité. Je dirai du bien de vous à mes supérieurs.$B$BQue diriez-vous de « $n du Syndicat » ? Continuez comme ça et ce titre sera peut-être le vôtre un jour !'),
(94244,'Les voilà enfin, mes épaulières !$B$BT''as déjà eu un de ces piailleurs perché sur l''épaule ? Je parie que non ! Leurs griffes, ça fait mal !$B$BMaintenant, ils ont un endroit où se poser toute la journée, et toi, t''as une bourse plus lourde !$B$B<Narkk lorgne ladite bourse.>$B$BPour l''instant !'),
(94245,'Oh, merci l''or, mes nouveaux gants sont ENFIN arrivés.$B$BVous n''avez pas idée depuis combien de temps je les attendais. Tous les autres gobs tiennent à travailler à mains nues, mais c''est comme ça qu''on perd un ongle. Ou un doigt !$B$B<Le chef de chantier retire vivement ses vieux gants crasseux et vous arrache la nouvelle paire des mains.>'),
(94246,'Ce sont des gants de dragonnet rouge ? J''ai entendu dire qu''ils coûtent très cher à fabriquer, mais qu''ils valent chaque pièce de cuivre. Je pensais m''équiper pour aller dégommer quelques-uns de ces petits dragons au nord-est, mais on m''a dit qu''ils crachent du feu.$B$BBref, je vous en débarrasse et je les enfile tout de suite ! Merci, mon pote !'),
(94247,'<Alan parle à voix basse.>$B$BVous ne trouvez pas un peu suspect d''apporter des robes élégantes en plein jour à un homme vêtu de cuirs sombres ?$B$BEnfin, hum, heureusement, je suis ici pour le compte du Kirin Tor, il n''y a donc aucune transaction louche sur le point d''avoir lieu. Aucune.$B$BLa robe, s''il vous plaît.'),
(94248,'La salopette bleue ! Dieu merci, j''ai enfin des vêtements de rechange convenables.$B$BPrenez ceci et passez votre chemin, je vous prie. Je n''ai pas le temps de bavarder, je dois surveiller la ferme et je ne peux pas me permettre d''autres distractions.'),
(94249,'C''est capuche que moi com-com-mander !$B$BMoi oublier pourquoi vouloir au début, mais moi prendre quand même.$B$BTiens, prends pièce brillante. Tombée de monstre de vase. Beaucoup, beaucoup de pièces !'),
(94250,'Ha ha ! Merci, mon pote. Je te dois une fière chandelle.$B$B<Kzixx plonge la main dans un petit sac en soie qu''il a déjà sur lui, rempli à ras bord de pièces, et en sort une poignée. Il compte une infime fraction de sa fortune et vous la tend.>$B$BÇa devrait suffire. Pas de reprise !'),
(94251,'Hmm.$B$BJe crois que t''es un peu $gperdu:perdue; si tu penses que je voulais ce pantalon tape-à-l''œil.$B$BJe vais quand même t''en débarrasser. On sait jamais quand un autre aventurier aura besoin d''une nouvelle paire !'),
(94252,'Quand je travaillais pour la KapitalRisk, je devais porter ces bottes toute la journée, tous les jours. Je pensais pouvoir les enlever et me mettre à l''aise dans ma propre hutte, mais je n''y ai pensé qu''après avoir mis de la boue partout.$B$BCes bottes-là ? Elles ont l''air bien plus confortables. Le mieux après courir pieds nus !'),
(94253,'Je compte me faufiler bientôt dans les portes de Zul''Gurub, mais il me faut l''équipement pour me fondre dans le décor. Je pense m''habiller comme un de leurs ritualistes.$B$BCe kilt coloré, c''est exactement ce qu''il me faut.'),
(94254,'Ma nouvelle robe ! Ravissant !$B$BEnfin, je peux porter ma robe ET mon chapeau de magicien.'),
(94255,'Ce sont mes nouvelles bottes ?$B$B<Kixxle a l''air très excité, mais son enthousiasme retombe dès qu''il pose les yeux dessus.>$B$BAh. Je croyais avoir annulé la commande de pantoufles quand j''ai compris à quel point ce serait idiot de crapahuter dans un marais avec les orteils à l''air. J''ai aussi commandé une nouvelle paire de vraies bottes, mais elles ne sont toujours pas arrivées.$B$BTant pis, ce fut un plaisir de faire affaire avec vous. Je les garde pour plus tard !'),
(94257,'Tu n''es pas $gle premier étranger:la première étrangère; à m''aider, $n. J''ai fini par comprendre que j''ai le défaut de supposer le pire de quiconque m''approche. Jamais je n''aurais imaginé que ce seraient des centaures que je regarderais avec une telle animosité, tandis que d''autres venus de bien au-delà du désert deviendraient mes alliés.$B$BNe prends pas cette transaction pour le début d''une amitié, mais sache que cet acte ne sera pas oublié.'),
(94258,'Minable $C apporter boisson bonne à Mudcrush !$B$B<Durtfeet vous arrache la potion de la main, manquant de vous arracher la main avec. Il l''avale sans réfléchir.>$B$BBoisson bonne, ET Mudcrush se sentir dur comme pierre maintenant !'),
(94259,'Nous avons terriblement besoin de ces potions ici à Gangrebois. Bien des forces corruptrices sont à l''œuvre ici, mais la nature elle-même est connue pour se déchaîner violemment quand on la provoque.$B$BJe soupçonne que ce ne sera pas la dernière fois que vous réapprovisionnerez notre stock, $n. Merci beaucoup pour votre aide.'),
(94260,'La nuit surtout, il est difficile de voir même les animaux du coin, qui ne cherchent pourtant pas à se cacher.$B$BImaginez alors combien il peut être difficile de repérer un agresseur qui reste caché exprès.$B$BCette potion m''aidera à garder les sens en éveil.'),
(94261,'L''équilibre doit être maintenu dans ce bosquet mais, malgré nos souhaits, cela implique de contrebalancer la paix constante par le chaos de la rage.$B$BParfois, quelques druides expérimentés prennent part à des rituels violents, à l''écart du reste d''entre nous ici à Havrenuit.$B$BUne grande potion de rage, comme celle-ci, en est un élément nécessaire pour surmonter leur penchant naturel à embrasser la tranquillité intérieure qu''ils ont eu tant de mal à maîtriser.'),
(94262,'Je retire ce que j''ai dit ! Des potions de mana, ce n''est pas la livraison la plus excitante à recevoir, mais je fais avec ce que je peux prendre.$B$BVoilà votre part. Maintenant, comme je l''ai déjà dit, circulez.'),
(94263,'Oh ! Je suis coincé ici depuis des lustres sans moyen de descendre ! Personne ne prend le temps de me secourir et je ne peux pas grimper pour sortir ; tout ce que je peux faire, c''est sauter dans la lave... ce qui me tuerait sans cette potion !$B$B<Durganon conclut la transaction, puis laisse « accidentellement » tomber la fiole.>$B$BOups ! On dirait que je suis coincé ici jusqu''à la fin de mon service.'),
(94264,'C''est qu''un des nombreux composants qu''il me faut pour mon rituel.$B$BMais bon, ça en fait un de moins à récolter.$B$BSi tu trouves autre chose de curieux, apporte-le-moi d''abord.'),
(94265,'C''est... du carburant de fusée gobelin !?$B$B<Pestlezugg approche doucement le récipient de son nez et en savoure une bouffée.>$B$BJ''adore l''odeur des explosifs au petit matin...$B$BNixx, de l''autre côté de la ville, refuse de me donner sa recette de carburant et préfère l''importer d''un fournisseur de je ne sais où. Quel gobelin stupide ! Il a un alchimiste plein d''enthousiasme JUSTE ICI qui adorerait cette affaire !$B$BBref, je me suis dit que j''allais le suivre, commander chez son fournisseur et voir si je pouvais trouver la formule moi-même.$B$BNe lui dites rien !'),
(94266,'J''ai vite appris, lors de mon exil, que la vieillesse m''avait déjà rattrapé. Même cette question de vie ou de mort qu''est le fait de quitter ma patrie s''est révélée difficile.$B$BTandis que j''apprends encore à me débrouiller vraiment seul en toutes choses, j''envoie de l''aide aux autres en attendant. Votre livraison de cet élixir est l''une des nombreuses du même genre jusqu''ici. J''apprécie que vous acceptiez d''aider quelqu''un qui, il y a quelques mois à peine, vous aurait peut-être aussitôt désigné comme une menace à éliminer.$B$BJe vous en prie, prenez cette pièce en remerciement.'),
(94267,'Attendez, vous m''avez apporté à boire... ?$B$BAh. Sans alcool, je vois. Je ne sais pas comment il y a eu un malentendu, mais je ne cherche certainement pas une « potion de vignesauvage ». Un Vignesauvage noir, peut-être...$B$BMais je parie que même ça a meilleur goût que la bouillasse qu''on veut me faire boire par ici. Passez-la-moi.'),
(94268,'Attendez, attendez, attendez ! C''est un heaume en plaques d''acier que je vois là ?$B$BSoit c''est une sacrée coïncidence, soit c''est vous qui avez trouvé mon mot ! Ouf, je m''inquiétais un peu, je croyais qu''un des contremaîtres allait tomber dessus en premier. Aucune chance que j''aurais été payé.$B$BAlors, euh, vous voulez bien me le céder ?'),
(94269,'Ma pièce est enfin arrivée ! Les profits vont s''envoler à partir de maintenant.$B$BVoilà votre part.'),
(94270,'Cette chaîne d''arme ? Ça garder gourdin dans main ?$B$BUgbert te remercier. Ugbert ogre le plus fort de tout Âprefange !'),
(94271,'On dirait que c''est plutôt vous qui m''aidez.$B$BVoici votre paiement.'),
(94272,'Ah, une arme de rechange. Ça tombe bien, la dernière m''a été volée par un gnoll !'),
(94273,'Quelle lame magnifique ! Je cherchais une nouvelle arme pour mon propre usage depuis un bon moment, et je crois que vous me l''avez apportée tout droit.$B$BMerci, $C. Votre gentillesse ne sera pas oubliée.'),
(94274,'Ooh.$B$B<Sans un mot de plus, Spek vous arrache la coiffe des mains et fait tinter quelques pièces avant de vous les lancer n''importe comment.>$B$BAu suivant !'),
(94275,'Mes pierres à aiguiser, hein ? Elles n''ont pas l''air bien affûtées, moi je trouve !$B$B<Burninate a du mal à retenir un sourire en attendant que vous riiez à sa blague nulle.>$B$BBah ! Donnez-les-moi ! Avec ces pièces, vous pourrez peut-être vous payer un sens de l''humour.'),
(94276,'La partie la plus importante de tout bon rituel... une lame cruelle pour faire couler le sang !$B$BLe sang va couler, oui.'),
(94277,'Alors voilà, je trifouillais les commandes comme d''habitude. Tirer un levier ici, appuyer sur un bouton là, vous voyez, le truc habituel.$B$BEt puis, pendant que je regardais ailleurs, un des leviers a sauté ! Je pensais pouvoir le renfoncer, mais ça n''a fait qu''empirer les dégâts.$B$BAlors j''ai demandé une nouvelle pièce solide, un bâtonnet en vrai-argent, que vous me livrez justement !$B$BUne fois de plus, l''opérateur de robinet Luglunket a pris les choses en main et s''en est sorti haut la main. Je vais vous prendre ça, maintenant.'),
(94279,'Votre livraison me surprend. J''avais demandé une simple arme de rechange à un forgeron qui passe souvent au refuge de Marshal, et je comptais la récupérer lors de mon prochain passage au camp.$B$BJe me sens bien plus en sécurité pour traverser le cratère avec une arme de secours. Elle a l''air assez tranchante pour abattre n''importe quoi, sauf les plus gros diablosaures.$B$BMerci, $gchaman:chamane;.'),
(94280,'Qu''est-ce que vous avez dans la main ? Oh, c''est le dragonnet mécanique que j''ai commandé ?$B$BPas possible, vous me sauvez la vie, $n ! J''étais justement en train de faire les derniers calculs avant de me taper tout le chemin jusqu''à Gadgetzan, juste pour récupérer du vrai matériel de relevé et me traîner ensuite jusqu''ici. Ça n''aurait PAS été une partie de plaisir.$B$BMaintenant, je peux m''en servir pour faire des repérages dans les montagnes et rapporter de vraies données !$B$B... Ce petit gars a bien une caméra ou quelque chose, hein ?'),
(94281,'Une cible d''entraînement avancée ? Bon, j''espérais plutôt une arme à feu, mais ça suffira peut-être à faire diversion pour m''éclipser s''ils ont un jour la drôle d''idée de me courir après.$B$BEst-ce qu''elle gigote dans tous les sens ? J''espère qu''elle gigote dans tous les sens.'),
(94282,'<Plutôt que de remettre en question la situation, vous tendez prudemment le monocle d''artisan et le placez à peu près là où se trouverait un monocle sur une personne ordinaire.$B$BLa vase répond à sa manière, en expulsant une poignée de pièces d''un autre endroit de son corps. Quelle horreur.>'),
(94283,'Vous trouvez peut-être curieux qu''une chasseresse elfe ait besoin de piètres explosifs gobelins.$B$BJe fais confiance à mon arc et à la férocité de Della, mais je cherche à étoffer mon arsenal avant de m''aventurer à Jaedenar. Je ne connais pas tous les tours des satyres et de leurs alliés, mais je serai prête.'),
(94284,'Une livraison longtemps attendue est une surprise encore plus agréable.$B$BJ''ai du mal à garder l''œil vif avec tant de prédateurs qui rôdent dans ces bois. Ces lunettes devraient m''y aider.'),
(94285,'<Narianna inspecte la détente instable avec curiosité, sous plusieurs angles.>$B$BÀ vrai dire, $n, j''espérais un appareil un peu... plus simple à comprendre. Je ne suis pas ingénieure, mais j''espérais bricoler un peu l''un de mes arcs. Je peux maintenant affirmer avec certitude que ce n''est pas une voie pour moi.$B$BVous ne repartirez pas les mains vides, cependant. Prenez ceci pour votre peine, je vous prie.'),
(94286,'Ho, ho ! N''agitez pas un de ces trucs à découvert comme ça ! Les cogneurs patrouillent aussi cette route, mon pote, et je ne peux pas me permettre qu''ils posent des questions.$B$BDonnez-le-moi avant de me faire passer pour un suspect.'),
(94287,'Oh, c''est $gun:une; $C maladroit qu''on a envoyé me livrer mes nouvelles lunettes ? $B$BJe vois maintenant à quel point ils se fichent de mon bien-être ! Ça a déjà mis deux semaines à arriver. DEUX SEMAINES ! Comment un nain est-il censé travailler la lave en fusion sans lunettes de protection ?$B$BBah ! Prenez votre pièce. Je ne respecte ma part du marché que parce que vous avez réussi à les livrer sans la moindre rayure sur les verres.'),
(94288,'Oh, vous n''êtes que $gle livreur:la livreuse;, oubliez cette offre. Je doute que vous surviviez.$B$BMais ces bombes ? Exactement ce que Bigblast a commandé. Je suis ici pour préparer un possible nouveau... en fait, vous savez quoi, je parie que ça ne vous intéresse pas, alors je vais me taire.'),
(94289,'Vous n''allez pas me croire, $R, mais j''ai fait une erreur très bête !$B$BJe trimballais ma grosse boîte à outils par ici pour faire des réglages très précis quand j''ai trébuché ! Heureusement, rien n''a été abîmé, mais mon micro-ajusteur gyromatique a atterri sur le pad de téléportation et... eh bien, il a disparu !$B$BAttendez, c''est vous qui me livrez mon micro-ajusteur de rechange ? Si oui, donnez-le-moi, vite, vite !!'),
(94290,'Qu-quoi c''est qu''ça... ? Hic !$B$BJe m''souviens pas d''avoir commandé de... hic !... machins-kits de réparation.$B$BPfff, bon, arrêtez d''jacasser, j''paierai c''que c''est ! Hic !'),
(94292,'Ce chapeau est pour moi ? Sinon, j''espère tout de même que vous accepterez de me le céder.$B$BVoici ce que j''ai à échanger. J''aimerais pouvoir offrir une plus grande compensation, mais autant je rêve d''un chapeau confortable, autant je tiens à ne pas avoir les poches vides si j''ai besoin d''autres marchandises ou services.'),
(94293,'Je suis content d''avoir cette cape, mais j''avoue que j''espérais aussi un peu d''aide.$B$BJe compte m''en servir pour envelopper les artefacts que nous pourrions extraire de la zone, pour les protéger et les cacher aux yeux avides des nagas et des centaures d''ici.$B$BMerci, $n.'),
(94294,'<Vous ne savez pas trop où poser les brassards, alors vous commencez à les déposer à proximité, sur un tas de débris.$B$BLa vase se penche en avant, menaçant silencieusement de faire de vous son prochain repas.$B$BAu lieu de ça, vous lancez vite les brassards n''importe comment vers la créature. Elle dévore son repas de cuir et crache quelques pièces en paiement. Elle ne semble plus avoir faim de vous, pour l''instant.>'),
(94295,'Mon erreur, j''avais oublié cette demande depuis un moment.$B$BIl me fallait un vrai casque pour me promener à Gangrebois pendant les nuits pluvieuses. Je suis peut-être devenu trop prudent, mais je ne fais même plus confiance aux gouttes de pluie dans ce bois.$B$BMerci.'),
(94296,'Comme je le pensais, j''avais raison.$B$BMerci, $C. Je me remets encore de mes pertes après une embuscade de gnolls en pleine nuit. Ne vous inquiétez pas, j''ai prévu de quoi les empêcher de me surprendre à nouveau.$B$BVoici votre paiement.'),
(94297,'Un nouveau carquois ? Pour moi ?$B$BJe n''en ai pas commandé, mais j''ai dit plusieurs fois que j''allais bientôt en chercher un. J''imagine que quelqu''un par ici a dû l''entendre.$B$BJe ne pourrais pas en toute conscience accepter ce cadeau sans paiement en retour. Prenez ceci, je vous prie.'),
(94298,'Pfff, ENFIN, je suis prêt à filer en douce sans laisser de traces !$B$BEuh, je veux dire... quoi ? Dépêchez-vous de me donner ces bottes !'),
(94299,'Ouais, ouais. Posez-les sur une caisse derrière moi, je m''en occuperai plus tard.$B$BVoilà ta monnaie, maintenant va embêter quelqu''un d''autre.'),
(94300,'Qu''est-ce que tu crois que Mukomonji a prévu pour ça ?$B$BRien. Rien du tout.$B$BMais Mukomonji doit l''avoir, et n''acceptera pas de « non » pour réponse. T''inquiète pas, man. T''auras ta pièce.'),
(94301,'Mes robes actuelles me servent au quotidien, mais je dois parfois porter quelque chose de plus cérémonieux pour montrer le respect qui convient aux esprits mêlés à mes rituels.$B$BTu as bien fait de m''apporter cette grande robe vaudou. Je la porterai fièrement le moment venu.'),
(94302,'Mon nouveau foyer est entouré de tortues, et pourtant je ne sais ni préparer correctement leur viande ni fabriquer de l''équipement avec leurs écailles.$B$BAussi honteux que cela me paraisse, ma survie a dépendu de l''aide d''autres que ceux de ma tribu. La gentillesse d''inconnus m''a rendu humble, tout comme les techniques simples mais efficaces qu''ils m''ont enseignées.$B$BJ''espère apprendre de cette cuirasse en écailles de tortue de la même façon.'),
(94303,'Super de voir que notre coursier ne nous a toujours pas fait faux bond ! J''avais besoin d''une nouvelle giberne pour ranger mes munitions depuis un moment.'),
(94304,'Vous savez, juste après avoir envoyé cette commande, j''ai compris qu''on n''allait sans doute pas bouger d''ici avant très, très longtemps.$B$BMais j''aurais bien besoin d''un endroit pour ranger mes objets de valeur avant qu''un autre voleur aux doigts agiles me chipe encore une de mes pierres précieuses.$B$BTenez !'),
(94305,'Oui, bien. Je vais vous en débarrasser, et les enfiler.$B$BJ''apprécie cette bonne action. Elle ne sera pas oubliée.'),
(94306,'Je ne suis pas du genre vaniteux, mais j''avoue que n''avoir qu''une seule robe pour ma vie quotidienne et mes expériences alchimiques n''a pas été très agréable.$B$BCette robe que vous apportez est pour les moments de détente, aussi rares soient-ils pour moi.$B$BJe suis d''autant plus reconnaissant de savoir que mes demandes d''artisanat ne tombent pas dans l''oreille d''un sourd. Merci.'),
(94307,'J''avais demandé une robe faite de cette matière pour nos recherches. J''espérais qu''il y aurait quelque chose à apprendre en défaisant cette robe, mais même maintenant, je commence à douter qu''on puisse en tirer le moindre savoir. Peut-être ai-je mal compris l''explication de Greta et commandé le mauvais objet ?$B$BQuoi qu''il en soit, vous vous êtes donné beaucoup de mal et êtes $gvenu:venue; de très loin. Je ne vous laisserai pas repartir les mains vides.'),
(94308,'Attendez, attendez, attendez ! Je vois ce sac dans votre sac à dos !$B$BNiby ne me laisse jamais m''entraîner à lancer des sorts sans surveillance, et il m''interdit de fouiller dans ses composants.$B$BAlors je voulais un sac à moi pour commencer à cacher ce que je trouve ! Comme ça, je ferai ce que je veux quand il ne regarde pas.$B$BDonnez-le-moi ! S''il vous plaît ? Je paierai, mais n''en parlez pas au gnome !'),
(94309,'C''est une ravissante ceinture, mais pourquoi me l''offrez-vous ?$B$B<Un sourire apparaît soudain sur le visage de Mylentha avant que vous ayez le temps de répondre.>$B$BÇa doit être l''œuvre de Moren. La prochaine fois, il devrait sans doute réclamer le cadeau lui-même pour ne pas me faire payer, moi qui le reçois, mais je suis sûre qu''il me remboursera quand il le verra autour de ma taille.$B$BC''est très gentil à vous de faire cette livraison. Merci.'),
(94310,'Merci, mon pote !$B$B<Spek lance une poignée de pièces vaguement dans votre direction.>'),
(94311,'C''est... un pantalon ?$B$B<Lolo baisse les yeux vers son équipement.>$B$BPas shûr de shavoir pourquoi j''ai beshoin d''un pantalon mais, je le prends ! ... hic !'),
(94312,'Hein ? Qu''est-ce que c''est ?$B$B<Le gobelin prend la chemise et l''examine d''un air de plus en plus perplexe. Lui montrer la commission n''arrange rien.>$B$BQuelle horreur ! Plutôt MOURIR que de porter ça ! Désolé, mon pote, mais je crois que celui qui a écrit ça s''est emmêlé les pinceaux. J''attends une livraison de pièces, de bombes et ce genre de trucs. Pas une chemise.$B$BMais je veux pas d''histoires, t''as déjà l''air assez effrayant comme ça. Prends quelques pièces pour ta peine.'),
(94313,'Vous tombez à pic, $n. Les tempêtes de sable se multiplient à Tanaris ces derniers temps. Les gens du coin apprécient d''avoir de l''équipement pour éviter que les vents violents leur envoient du sable dans la figure.$B$BLe problème, c''est que chacun a sa propre idée de la « mode », même ici dans le désert, et il faut faire attention à ce que nos affaires ne ressemblent pas trop à l''équipement des Bat-le-désert. La dernière chose qu''il nous faut, c''est que nos fournisseurs soient pris pour des bandits et abattus !$B$BAlors il est temps de faire un essai avec ce masque.'),
(94314,'Quand j''ai été exilé du marais des Chagrins, j''ai voyagé loin avant de finalement m''installer ici.$B$BMais comme je ne suis pas moi-même un Fanécorce, je n''ai pas le droit de porter leurs robes de cérémonie. Je continue de porter les habits de la vie que je ne vis plus.$B$BJe ne m''attendais pas à ce que mon appel soit entendu au-delà de ces murs. Maintenant, aussi modestes que soient ces robes, vous m''avez donné l''occasion de dire un dernier adieu à mon ancienne vie.'),
(94315,'Cette ceinture en soie terrestre fera un beau collier pour Dadanga. Merci.'),
(94317,'Votre gentillesse d''aujourd''hui trahit votre nature intéressée. Mais au service de quoi, au juste ? D''un homme brisé venu d''un monde que vous ne verrez jamais ?$B$BNon, bien sûr que non. Vous n''agissez pas avec bienveillance pour le bien de cet étranger bizarre. Vous agissez au service de votre propre ego, peut-être en quête de rédemption pour quelque acte inavoué qui a terni votre passé.$B$BNe soyez pas $gvexé:vexée;. Vous et moi nous ressemblons bien plus que vous ne voulez le croire.'),
(94318,'Ah, vous êtes juste là pour une livraison ? C''est bien moins amusant, mais si vous avez cette potion de protection contre le Feu supérieure sur vous, arrêtez de tourner autour du buisson brûlé et donnez-la-moi !'),
(94319,'Vous tombez à pic, coursier. Le maître vous transmet sa gratitude.$B$BVeuillez prendre ce paiement pour votre peine, à condition de ne poser aucune autre question et de reprendre directement la route.'),
(94320,'Jamais je n''appellerais « don » quoi que ce soit qui vienne de cet infâme humain, mais ce Don d''Arthas se révélera tout de même précieux pour mes recherches.$B$BJe m''attends à ce que mon retour tant attendu à Quel''Thalas soit difficile d''une manière que je ne peux même pas imaginer. J''espère qu''il y a des leçons à tirer de l''étude des objets et des préparations du Fléau.'),
(94321,'Les flacons de résistance chromatique sont un outil essentiel quand on manipule plusieurs éléments à la fois.$B$BMalgré mes années de pratique, je me retrouve encore submergé par ces forces quand je considère mon pouvoir comme acquis.$B$BUn petit coup de pouce ira loin dans mes recherches. Si vous décidez un jour de suivre mes traces, je vous conseille d''en chercher beaucoup bien avant le début de vos épreuves.$B$BMerci de m''avoir apporté ceci.'),
(94322,'Ah, je vous attendais. Parfois, je dois traverser les dunes vers le Fort cénarien sans escorte. Je peux me défendre si je croise un ver des sables ou une tarentule, mais les silithides sont trop pour moi.$B$BUne potion comme celle-ci me donne la volonté de foncer à travers eux, et j''espère les avoir semés le temps de redevenir vulnérable.$B$BMerci, $n.'),
(94323,'Dans des champs pétris de mort et de chagrin, quelques vieux os et des caisses brisées sont un spectacle ordinaire.$B$BMais ce petit coin est différent. Visiblement, quelqu''un est passé ici avant moi, mais je crois que la nature a aussi essayé de se renouveler ici. Visiblement, elle a échoué.$B$BJ''attendais que la potion que vous apportez arrive. Je soupçonne qu''il n''en sortira rien, mais je compte l''utiliser avec les herbes restantes ici pour tenter d''insuffler un peu de vie nouvelle dans ce coin des Maleterres.'),
(94326,'<Kum''isha examine la ceinture. Son affreux visage à crocs tressaille ; une lueur d''espoir d''un semblant d''approbation.>$B$BAuriez-vous été aussi $gnégligent:négligente; si elle avait été faite pour votre propre usage ? Vous présenteriez-vous vraiment avec un équipement fait main truffé de défauts ? $B$BCombien de ces défauts viennent d''une main inexpérimentée, et combien simplement de votre satisfaction prévisible pour la médiocrité ?$B$BPrenez votre pièce et partez, mais haut les cœurs ! Si peu d''entre nous sont capables de grandeur.'),
(94328,'Ce sont les éperons en mithril que j''ai demandés ? Il était temps. Si Hastings les avait commandés quand je me suis plaint la première fois, ce serait ma deuxième commande de remplacement.$B$BVoici votre paiement.'),
(94334,'Je... Qu''est-ce que C''EST ? À quoi me servirait une caisse fragile et lourde ?$B$B<Rayan écoute votre description d''un air sceptique avant de lorgner l''appareil compact.>$B$BJe ne crois pas une seconde que ce qu''il y a là-dedans puisse résister à une pratique magique de notre calibre, mais je suppose que je dois me montrer reconnaissant de vos efforts admirables.$B$BTenez. Ne dépensez pas tout au même endroit.'),
(94337,'Oh, Dieu merci, vous faites BIEN bip ! Je commençais à croire que mon séjour dans la tour commençait à me peser.$B$BVous dites que c''est l''appareil de sécurité que j''ai demandé ? Et il s''appelle bel et bien Alarme-o-bot ? Un nom amusant, mais pas très inventif si un simple serviteur l''a trouvé lui aussi, ha.$B$BQuoi qu''il en soit, ce sera un essai amusant. J''espère qu''il ne va pas exploser ?'),
(94340,'Intéressant, je n''en avais jamais vu. Ce n''est pas moi qui fais la plupart des achats pour le Fort cénarien, mais je suis chargé de l''inventaire des composants et, apparemment maintenant, des pièces d''ingénierie.$B$BQuelque chose doit remuer sous les sables. Je ne vois pas pourquoi d''autre nous commencerions à stocker toutes sortes de marchandises diverses.$B$B<Khur vous regarde d''un œil perçant.>$B$BSachez-le : nous ne sommes pas prêts. Considérez toute future commande de notre part comme prioritaire.'),
(94346,'Mon bandeau ? À vrai dire, je ne m''attendais pas à ce que cette commande-là, entre toutes, soit honorée, surtout avec un tel souci des délais. Jusqu''ici, je n''avais demandé que des choses utiles à Karazhan dans son ensemble, ou pour d''autres qui avaient besoin d''outils pour leur métier.$B$B... Vous pensez qu''une commande pour un nouveau matelas serait honorée, elle aussi ?'),
(94347,'Bien, notre première livraison ! Aussi petite soit-elle, ici on prend tout ce qu''on peut.$B$BJ''espère vous revoir bientôt, vous ou vos associés. Si les marchandises continuent d''arriver, les paiements continueront de suivre.'),
(94350,'<Il semble que votre livraison soit arrivée trop tard, mais c''est peut-être une consolation que le corps soit manifestement là depuis un bon moment. Il y avait peu ou pas de chances que vous arriviez avant sa mort.$B$BQuoi qu''il en soit, vous vous retrouvez avec un objet qui ne vous sert à rien, et $gun paladin humain:une paladine humaine; comme vous doit parfois recourir à des mesures désespérées pour sa propre survie. Qui viendrait vous reprocher de prendre la rémunération que vous méritez ?>'),
(94351,'Ouais, ce sont les bottes que j''ai commandées. J''avais une super paire de chaussures pour marcher dans la neige qui s''est retrouvée mélangée avec l''armure que j''ai d''habitude sous la main pour la vendre. Je n''ai même pas remarqué ce que j''avais vendu jusqu''à ce que l''acheteur les rapporte pour une réparation !$B$BDepuis, je suis à la recherche d''une paire de bottes bien chaudes et douillettes pour les nuits fraîches.$B$BEt les voilà ! Merci, mon pote.'),
(94352,'C''est une sorte de farce ? Je n''ai rien demandé de tel ; je suis tout à fait capable de m''occuper de ma garde-robe.$B$B<Vous présentez la lettre à Joy. Elle la lit avant de donner à Rayan un coup de coude assez fort pour le faire trébucher d''un pas sur le côté.>$B$BJ''ai reconnu cette écriture tout de suite. Très bien, je vais jouer le jeu. « Merci infiniment, $r ! Mon turban est enfin arrivé, après tout ce temps. »$B$BMaintenant, arrête de te faire passer pour moi, Rayan. C''est glauque, et tu es nul à ce jeu-là.'),
(94355,'Quel heureux coup du sort ! La veste de smoking est enfin arrivée. Enfin, je vais pouvoir passer une journée sans qu''on me culpabilise pour le récent accident de lessive.$B$BEt quelles coutures ravissantes, mes compliments au tailleur. Si j''avais ma propre fortune, j''envisagerais d''en acheter une seconde pour en avoir une à moi.'),
(94358,'Je ne m''attendais pas à ce que $gce soit un:ce soit une; $R qui me livre mon masque. Excusez mon éclat, même si j''aurais préféré que vous laissiez simplement le colis à l''entrée de la grotte avant de repartir.$B$BJe me cache du Marteau du crépuscule, voyez-vous. Ce masque n''est qu''un moyen de plus de dissimuler mon identité. Peut-être qu''en me couvrant assez, je pourrai quitter cette tanière en m''inquiétant davantage des silithides déchaînés que de cultistes assoiffés de vengeance.'),
(94360,'Maître être content ! Grosse bourse pour éclats. Toi malin de donner bourse. Sinon moi manger toi !$B$B<Le diablotin se lèche les babines d''un air diabolique.>$B$BToujours envie manger toi. Pars avant moi changer d''avis !'),
(94369,'<Talaanis Chantelombre écoute attentivement votre récit de ce qui s''est passé au-dessus du sanctuaire d''Akir, et du projet d''Elaadrin de quitter l''île de Zephras.>$B$BJe dois y réfléchir davantage mais, à voir le bon côté des choses, nous nous sommes débarrassés de Lorthuna et avons privé le culte de son chef. Notre foyer n''a pas encore été envahi et, à l''échelle de temps des demi-dieux élémentaires, il pourrait se passer des années... voire des décennies, avant qu''Al''Akir daigne tourner son attention vers nous.$B$BIl y a beaucoup à craindre maintenant, mais aussi beaucoup à célébrer.'),
(94373,'Bien joué, $Gmon gars:ma fille;. T''as prouvé que t''es $gprêt:prête;. La terre, c''est le socle de toute chose. Elle te protégera, mais seulement si tu lui montres le respect qu''elle mérite. Même la pierre peut bouger si on l''offense. Apprends ses voies, et tu deviendras plus sage que la plupart. N''oublie jamais les secrets qu''elle te confie. $B$BJe vais te fabriquer un sapta maintenant ; accepte-le, et tu suivras la vraie voie.'),
(94374,'Ah... $n... la terre t''accueille, même sur cette terre gelée. $gLié:Liée; de corps et d''esprit, tu avanceras en sachant que les montagnes sont ta force, les plaines ta patience, et le monde ton essence.$B$BPour réussir ce rite, tiens-toi humblement devant la terre. Les autres éléments ne sont pas aussi immobiles : ils s''affrontent et rugissent. Apprends leur double nature, même ici, parmi la neige et la pierre.'),
(94375,'Bien joué ! Sache-le : les totems, c''est pas juste une marque de ta place parmi les chamans. Ce sont des outils, un point de concentration pour les sorts liés à la pierre, au sol et aux autres éléments. À mesure que tu gagneras en sagesse, davantage de la puissance de la montagne s''ouvrira à toi. Les maîtres sauront quand tu seras $gprêt:prête; pour la suite. Mais pour l''instant, prends ce totem, et laisse la terre parler à travers toi.'),
(94449,'Hmm... c''est l''ancien qui t''envoie, hein ? Bah, la parole d''un chaman, c''est du solide, alors j''vais pas discuter. Ça veut dire que t''es $gprêt:prête; pour le sapta suivant. Le sapta du feu. Je le vois déjà dans tes yeux : la brûlure, la faim. T''as goûté au pouvoir, et maintenant t''en veux plus. Mais fais attention à toi, $n. Souviens-toi de ce que la pierre t''a appris. Le feu est facile à manier, mais dur à maîtriser. Sache quand te retenir.'),
(94466,'Ça fera l''affaire, $N.$B$BLe feu, c''est pas que fureur et ruine, retiens bien mes paroles. C''est la vie, c''est la forge, c''est le souffle de la création. Toute chose est liée par l''équilibre. Une force tempère l''autre et lui donne son sens. Sans ombre, la lumière n''est qu''un éblouissement. Sans flamme, la pierre n''est qu''un souvenir froid.$B$BMaîtriser la magie, c''est savoir quand mélanger, pas seulement brûler. Voilà la vraie sagesse, $gmon gars:ma fille;.'),
(94467,'Une flamme chauffée à blanc s''embrase dans la coupe lorsque vous y déposez la braise. Vous sentez les effets magiques du sapta parcourir votre corps, et le feu danse en rythme devant vous.$B$BVous placez le haut de la torche dans le bassin, et elle s''enflamme aussitôt. La fumée semble dériver vers le sommet de la montagne qui vous domine.'),
(94468,'Par la barbe de Madoran, ton esprit brûle plus fort que toutes les torches que j''ai jamais vues, $N, et y a de quoi en être $gfier:fière;.$B$BContinue sur cette voie, et les éléments plieront à ta volonté. Les nôtres viendront te demander sagesse et conseil. Alors laisse-moi être le premier à t''offrir mes chaleureuses félicitations, et à te remettre ton nouveau totem. Tu l''as bien $gmérité:méritée;, $gné:née; de la flamme.'),
(94472,'Prenez ceci et souvenez-vous : c''est sacré.'),
(94473,'Que le feu brûle dans votre cœur, $n.$B$BLes éléments vous attendent.'),
(94479,'Ah oui, les pièces de métal moulées utilisées pour construire les machines de guerre qui ont ravagé ces collines il y a des années. Beaucoup ont déjà été récupérées par des survivants ou des bêtes. Cette pièce-ci est différente : je crois qu''un certain ingénieur la cherche peut-être encore.'),
(94480,'Bien joué, $n. Merci.'),
(94481,'Bien joué, $n. Merci.'),
(94483,'Bien joué, $n. Merci.'),
(94493,'Les cultistes d''Al''Aketh nous ont tendu une embuscade presque sans prévenir. Beaucoup, dans ma tanière, sont blessés ou mourants. J''ai tenté d''envoyer un message à Valanaar, mais il semble que mes efforts aient été vains.$B$BJe vous en prie, si vous êtes venu$g:e; jusqu''ici, je vous supplie de nous aider. Je ne sais pas combien de temps encore mes compagnons pourront survivre à cet assaut.'),
(94504,'Notre terrier se sent plus serein en votre présence à présent : vous avez montré que vous suivez notre chemin, que vous êtes de notre côté, et que vous apportez de bonnes choses. Voilà la voie à garder, la voie que nous vivons.'),
(94532,'Bien joué, $n. Merci.'),
(94533,'Bien joué, $n. Merci.'),
(94535,'Bien joué, $n. Merci.'),
(94556,'Jom-jom sauvé par petit, hmm ?$B$BPetit est ami.'),
(94613,'C''est le grand patron en personne qui t''envoie, hein ? Tu viens donner un coup de main, ou juste me harceler pour des chevaux comme le dernier type ?'),
(94614,'La lutte contre les nuisibles fait partie du travail de tout fermier. Merci pour votre aide.'),
(94615,'Je le savais ! C''est ces fichus coyotes !'),
(94616,'Prenez le sapta de l''eau et trouvez l''eau souillée de l''étang de la marche de l''Ouest, $n. J''ai grande confiance en vos capacités.'),
(94617,'Merci, $n.'),
(94618,'Bien joué, $n. Merci.'),
(94668,'Hé, hé ! Regardez-moi ça. Une autre victime... euh, $gun autre concurrent:une autre concurrente; qui veut faire ses preuves au bord du précipice du pouvoir !

Eh bien, approche, l''ami. C''est ton jour de chance... ou pas.'),
(94669,'Un choix très sage.'),
(94672,'Bien joué, $n. Merci.'),
(94678,'C''est de la bave de gnoll que vous avez sur vous ? Peu importe. En toute autre circonstance, je me demanderais d''où ça vient, mais ça...$B$B<Cedric vous désigne de la tête aux pieds d''un geste de la main.>$B$BC''est ce qu''on fait, par ici.'),
(94679,'Bien joué, $n. Merci.'),
(94680,'Bien joué, $n. Merci.'),
(94727,'Aïe ! Aïe ! Plus taper ! Toi vouloir quoi ?'),
(94733,'Gobelin envoyer toi ? Moi pas aimer petit gobelin. Lui parler trop.

Mais moi aider Chub''chob. Lui bon ami.'),
(94734,'Toi faire bon travail.

Baie sentir miam miam bon.'),
(94737,'Il a dit ça ? Sur moi ? Bah, peu importe.

Il est temps de se concentrer sur ce qui compte vraiment : garder ce vieux Renifleur content, et par Renifleur, je veux dire Chub''chob.'),
(94744,'C''est Krom''rosh qui t''envoie ? Il est plus autoritaire qu''un porcher qui a encore ses dents de lait.$B$BRemarque, je ne vais pas refuser des muscles en plus.'),
(94745,'Écoutez-les implorer leurs dieux sans obtenir de réponse. La seule vraie force est entre nos propres mains !'),
(94768,'J''aurais adoré voir la tête de Kilgar quand tu lui as montré à quel point il était vraiment exposé.

Et maintenant, je peux.

<Da''grosh éclate de rire en jetant la tête de Kilgar dans la poussière.>'),
(94773,'Vous avez rendu un grand service à la Lumière en devenant un exemple éclatant pour ceux qui parcourent ces terres dangereuses et au-delà. Je vous en prie, acceptez cette leçon en remerciement de tout ce que vous avez fait.'),
(94775,'Bien joué, $n. Merci.'),
(94776,'Bien joué, $n. Merci.'),
(94777,'Bien joué, $n. Merci.'),
(94778,'Je suis heureux que vous soyez arrivé$g:e;, $n. Nous aurons beaucoup de choses à discuter, mais le plus important est votre formation aux voies de la Lumière.$B$BIl y a des leçons que tous les serviteurs de la Lumière doivent apprendre. Si vous êtes $gprêt:prête;, nous allons commencer à en aborder quelques-unes dès maintenant.'),
(94782,'Combien d''membres du Fléau t''as dû tuer en v''nant ici ? Laisse tomber, on voit juste pas beaucoup d''monde par ici. Le village est coincé dans c''coin d''la montagne depuis longtemps.'),
(94789,'Oui, je vais te donner ce qu''il faut pour concentrer les sorts de vent et faire appel aux esprits de l''air. Prends ce totem et, quand tu seras $gprêt:prête;, reviens t''entraîner avec moi.'),
(94819,'Continuez à servir la Lumière et vous deviendrez $gun grand:une grande; $C, $n. Restez vigilant$g:e; et dévoué$g:e; !$B$BVous êtes $gprêt:prête; pour votre prochaine leçon de service.'),
(94820,'Bien joué, $n. Merci.'),
(94821,'Vous avez pris votre temps pour arriver, $n. Mais vous êtes $gexcusé:excusée;, vu votre dévouement au service de la Lumière. Je vous prie d''écouter attentivement cette leçon.'),
(94822,'Vous avez pris votre temps pour arriver, $n. Mais vous êtes $gexcusé:excusée;, vu votre dévouement au service de la Lumière. Je vous prie d''écouter attentivement cette leçon.'),
(94823,'Vous avez pris votre temps pour arriver, $n. Mais vous êtes $gexcusé:excusée;, vu votre dévouement au service de la Lumière. Je vous prie d''écouter attentivement cette leçon.'),
(94824,'Vous avez pris votre temps pour arriver, $n. Mais vous êtes $gexcusé:excusée;, vu votre dévouement au service de la Lumière. Je vous prie d''écouter attentivement cette leçon.'),
(94832,'Hmm... T Belle, vous dites ?

Ce nom me dit quelque chose... Ah oui. Thomas ! Thomas Belle.'),
(94841,'Où avez-vous dit avoir trouvé ça ? Je suis surpris que vous soyez encore $gentier:entière;. Merci, gamin.$B$BVous savez, si vous avez l''habitude de rendre service, je parie que plein de gens par ici auront du travail pour vous. Pourquoi ne pas rester un peu dans le coin ?'),
(94842,'Merci, $n.'),
(94843,'Rien de tel qu''une dure journée de travail, hein, $N ? C''est bien d''avoir donné un coup de main.'),
(94857,'Bien joué, $n. Merci.'),
(94858,'Merci, $n. Nous pouvons tous nous reposer ensemble, maintenant.

Si cela ne vous dérange pas, j''aimerais rester seul un moment. Je suis sûr que d''autres familles attendent quelqu''un comme vous. Peut-être même arriverez-vous à temps, la prochaine fois.'),
(94861,'Ce satané gamin...$B$BMême si c''est une tête de mule, Curly est un bon travailleur. J''espère qu''il va bien se remettre et qu''il apprendra un peu de bon sens. Ça aurait pu bien plus mal tourner si vous n''aviez pas été là. Merci d''avoir veillé sur lui.'),
(94872,'<Les yeux de Gorhak s''écarquillent lorsque vous lui tendez le paquet de totems sculptés, mais il fronce les sourcils en relevant le regard vers vous.>$B$BJe ne suis pas un imbécile, étranger. Ce don n''est pas sans raison. Tu veux quelque chose, de moi ou de notre clan. J''ignore quoi.$B$B<D''un seul geste de la main, l''intendant s''empare du sac.>$B$BEt aujourd''hui, je me moque de tes arrière-pensées.$B$BBienvenue au village Magram, étranger.'),
(94873,'<Molkar jette un œil dans le sac. Un sourire en coin étire ses lèvres et ne s''efface qu''un instant lorsqu''il aperçoit un totem manifestement faux. Il fait mine de ne pas le voir.>$B$BJ''ignore ce qui a poussé un étranger à offrir un tel présent à notre clan. C''est une grande aubaine pour notre peuple, car le clan Magram s''est montré particulièrement féroce ces derniers temps.$B$BTu n''as plus besoin de marcher prudemment dans notre village. J''en informerai Uthek, qui en parlera au Khan.'),
(94877,'Vous faites honneur à votre Alliance, gnome. Si l''aristocratie de Hurlevent avait ne serait-ce que la moitié de votre courage, nous aurions mis fin à cette guerre il y a des années.'),
(94879,'Merci, $n.'),
(94881,'Merci, $n.'),
(94884,'Bien joué, $n. Merci.'),
(94885,'Ces notes arrivent trop tard, je le crains. Nous savons déjà très bien quels dangers rôdent à Clairbois. Ce qui est plus inquiétant, c''est que vous les ayez trouvés.'),
(94886,'Si vous êtes ici, c''est qu''Amberhall doit harceler le chevalier-commandant à propos de nos rapports manquants. Ne vous laissez pas avoir par ses belles paroles : elle vendrait votre âme si elle pensait qu''elle valait quelque chose.'),
(94887,'<Le maréchal Ryan réagit à peine à votre approche. Il semble sur le point de s''effondrer.>'),
(94889,'Bien joué, $n. Merci.'),
(94890,'Ce n''est pas vraiment ce pour quoi j''avais signé quand nous avons commencé cette patrouille, mais c''est une bonne chose que nous soyons arrivés à temps.'),
(94891,'Vu le temps que vous avez mis, je commençais à craindre d''avoir mal jugé vos talents. Mais il semble que vous étiez exactement l''outil qu''il fallait pour ce travail.

Et ce Riftan. Toujours en vadrouille, alors ? Je savais bien que vous vous entendriez à merveille !'),
(94892,'Toujours fidèle au devoir jusqu''au bout. Merci de m''avoir apporté ceci, $c.'),
(94893,'Merci de m''avoir apporté ceci, $c. Je comprends pourquoi ce lâche de Demar n''a pas osé se montrer devant moi.

Si vous comptez rester pour les aider, prenez soin de vous. Demar est un héros, mais c''est ça le problème avec les héros : ils excellent à faire tuer les autres.

Imbécile...'),
(94894,'Des nouvelles bien troublantes, $gmon ami:mon amie;. Mais cela ne change pas grand-chose. Nous sommes déjà en guerre, et à une échelle bien plus vaste qu''un simple hameau aux confins du territoire de l''Alliance. Nous n''avons pas les ressources pour soutenir une vendetta personnelle.

Bien d''autres foyers que ceux des Riverglades ont été rasés par la menace de la Horde. Si Brant pouvait mettre son ego de côté, lui et sa cavalerie pourraient accomplir de grandes choses pour l''Alliance. Je vois maintenant que c''est peine perdue.'),
(94895,'Où avez-vous dit avoir trouvé ça ? Je suis surpris que vous soyez encore $gentier:entière;. Merci, gamin.$B$BVous savez, si vous avez l''habitude de rendre service, je parie que plein de gens par ici auront du travail pour vous. Pourquoi ne pas rester un peu dans le coin ?'),
(94912,'Salutations, $c. Je suis heureux de rencontrer un autre druide parmi les Skyborne, et d''être parmi les premiers à vous souhaiter la bienvenue en Azeroth.$B$BJe pense que vous verrez que mes confrères druides du Cercle cénarien ont beaucoup de sagesse à vous transmettre, $genfant:enfant; de la nature.'),
(94914,'Ah, je vois que vous maîtrisez déjà la forme d''ours. Bien, bien. Vous êtes en bonne voie, jeune druide.'),
(94923,'Merci, $n.'),
(94924,'Vous en avez abattu pas mal, hein ? Vous n''êtes peut-être pas aussi $gmou:molle; que je le pensais au départ.$B$BJ''espère que les busards se régalent de ces sauvages.'),
(94925,'Oui, ceux-ci feront parfaitement l''affaire. Laissez-moi les emballer pour que vous les livriez.'),
(94927,'Dunston est retourné à Farholde ? Enfin ! La prochaine fois que je le vois, c''est lui qui paie la tournée. Merci pour votre aide. Je vais peut-être enfin revoir un vrai lit bientôt.'),
(94928,'Merci, $n.'),
(94929,'Ça vient de Biggs ? Je le croyais mort. Maintenant je reconnais cette odeur. Vous venez du marais, pas vrai ?

Cette livraison n''arrive pas une minute trop tôt. Nos liens avec l''Alliance étant coupés, ce sont les seules provisions sur lesquelles nous pouvons compter.

Je vous demanderais bien de lui transmettre mes salutations, mais j''imagine que le voyage jusqu''ici mérite au moins une bonne semaine de repos et un ventre plein de viande. Je vous en prie, restez. Vous êtes en sécurité entre nos murs.'),
(94930,'Où est-ce que tu as dit avoir trouvé ça ? Je suis surpris que tu sois encore entier. Merci, petit.

Tu sais, si t''as l''habitude de rendre service, je parie que plein de gens par ici auront besoin de toi. Pourquoi tu resterais pas un peu ?'),
(94931,'Merci, $n.'),
(94946,'Ah, vous voilà. Parfait. Il va nous falloir du temps pour nous installer ici, alors vous voudrez peut-être en profiter pour explorer la ville. Mais attention : évitez de trop vous éloigner de la sécurité de la ville proprement dite.  

Aussi idyllique que paraisse cette nouvelle terre, il peut être extrêmement dangereux de s''aventurer hors de Dalaran sans préparation ni expérience suffisantes.'),
(94947,'Salutations, $c. Je suis Bolvar Fordragon, régent du trône de Hurlevent.$B$BUn messager du Kirin Tor m''a annoncé que je recevrais des membres du Haut ordre, et vous voici. Cela fait longtemps qu''un haut-elfe ne s''est pas tenu dans cette salle du trône, mais je suis heureux de vous accueillir aujourd''hui en invité.$B$BAu nom du roi, je vous souhaite la bienvenue à Hurlevent et vous autorise à voyager librement sur les terres de l''Alliance. Bienvenue en Azeroth, Skyborne.'),
(94961,'Merci, $n.'),
(94963,'<Il semble que Fuzzle avait amassé une jolie somme d''or, du moins selon les critères des gnolls. On dirait que c''est à vous, maintenant.>'),
(94968,'Que ceci serve de message.

Lok''tar !'),
(94969,'J''ai vraiment cru que c''était la fin pour moi. Prenez ceci, c''est bien le moins que je puisse faire. Et si quelqu''un demande, vous ne m''avez jamais vu là-dessous.'),
(94971,'L''attribution d''une monture est un rite de passage essentiel pour tous les paladins. Je suis heureux de vous remettre maintenant votre propre cheval de guerre.

Que ce cheval de guerre vous serve bien, paladin des Réprouvés.'),
(94972,'Comme je le soupçonnais : des liens magiques et un chiffre d''ombre. Il faudra du temps pour percer les secrets qu''il renferme.

Quoi qu''il en soit, votre travail m''a été d''une grande aide, $n. Je me mets à l''ouvrage sur-le-champ.'),
(94973,'Une trouvaille curieuse, $n. Si cela vient de la forteresse, ce doit être important.'),
(94974,'Le moulage devrait tenir. Voyons ce que nous pouvons faire.'),
(94975,'Un présent de nos ennemis, qui vous revient.'),
(94980,'Belle trouvaille que vous avez là. Voyons ce que nous pouvons faire.'),
(94981,'Exactement ce qu''il nous fallait.'),
(94982,'C''est plutôt macabre, $n. Nos alliés seront satisfaits de vos actes.'),
(94983,'Vos découvertes sont troublantes. Et ceux-ci... ceux-ci sont bien mystérieux... Comme c''est étrange...

<Le sergent Riftan s''arrête un instant pour fixer les souvenirs.>

Ils ont quelque chose de sombre, une sorte d''énergie. Vous le sentez ?'),
(94984,'Comme je le soupçonnais : des liens magiques et un chiffre d''ombre. Il faudra peut-être des semaines pour en comprendre le contenu.

Quoi qu''il en soit, votre travail m''a été d''une aide précieuse, $n. Je m''y mets immédiatement.'),
(94997,'C''est Riftan qui vous envoie ? Ce vieux chien combat ces satanés cultistes depuis si longtemps que je crains que la fatigue ne commence à lui peser sur l''esprit.

Ah, voilà que je me remets à divaguer. Pardonnez-moi. Ses inquiétudes sont peut-être fondées.

Voyons ce que vous avez là.'),
(94998,'Le travail minutieux sur ces objets est tout à fait remarquable. Ce serait dommage qu''ils soient perdus.

Écoutez. Si vous me laissez les examiner de plus près, je pourrai peut-être fabriquer quelque chose d''utile. Tout ce que je demande, c''est de pouvoir en garder un pour l''étudier.'),
(94999,'Merci, $n.'),
(95006,'Alors... ce Ve''han Serre-griffe. Ce nom m''est connu. Un ancien druide du Cercle cénarien.$B$BMais s''en prendre à un dieu sauvage ? Pourquoi ferait-il cela ? Dans quel but ? Tuer ne serait-ce qu''un demi-dieu mineur des étendues sauvages, c''est... Eh bien, ce n''est pas une chose dont un mortel devrait même être capable.'),
(95026,'Un vrai chasseur, hein ? Toi apporter la sécurité à nous ici.'),
(95027,'Parfait ! Je vais juste les faire tremper pendant la nuit, et ils feront un bel empennage.'),
(95033,'Bien joué, $n. Merci.'),
(95034,'Alors maintenant, vous comprenez. À bout de forces, transpercé par une douzaine de lames gnolles, il s''est cabré pour me frapper. Dans cet ultime instant, nos regards se sont croisés, et j''ai compris qu''il savait encore qui il était et qu''il me reconnaissait. Il savait ce qui se passait, mais il n''avait aucun contrôle sur lui-même. C''était le pire.$B$BSi une telle chose est possible, je veillerai à ce que la créature qui l''a condamné meure, pour qu''elle n''inflige plus jamais cette horreur à aucun être vivant. Je le jure sur le ciel au-dessus de nous.'),
(95036,'Maintenant que nous avons les matériaux nécessaires, il ne nous manque plus qu''un forgeron pour nous fabriquer la lame. Je crois connaître le forgeron qu''il nous faut.'),
(95041,'Ces cartes semblent un peu humides... mais je peux faire avec ! Merci, $n !'),
(95042,'Vous remarquerez sans doute la corruption qui imprègne cette gemme. Pour ce qui vous concerne, la magie nécessaire pour dissiper le mal que les sorcières nagas y ont insufflé est plutôt simple. Dommage, vraiment : on pourrait apprendre beaucoup de tels pouvoirs.$B$BJe suppose que vous ne seriez pas prêt$g:e; à abandonner la quête qui vous a mené$g:e; à cette gemme, pour me la vendre à la place ? Elle pourrait s''avérer précieuse pour mes... recherches universitaires.'),
(95059,'Ce gobelin n''est qu''un moyen d''arriver à nos fins. Certaines transactions doivent être menées pour garantir la sécurité et la réussite de notre peuple.'),
(95062,'Bien joué, $n. Merci.'),
(95064,'Merci, $n.'),
(95065,'Pile au bon moment ! J''en ai attrapé un gros avec mon dernier appât. Belle journée jusqu''ici. Ça mord vraiment bien par ici !$B$BÉcoutez, puisque vous avez eu la gentillesse d''aider ce vieil homme à faire tourner ses affaires, que diriez-vous de quelques poissons pour la route ?'),
(95066,'Il semble que Cornelius se soit montré très efficace à son poste, avec votre aide, bien sûr.

Malheureusement, les célébrations nous détournent du travail qui reste, et nous exposent à des faiblesses inutiles, mais... un moment pour mesurer nos progrès est peut-être de mise.'),
(95107,'Ce bâton a imposé une loi cruelle à cette terre. Maintenant, les Mort-bois doivent mettre l''un des leurs au repos.'),
(95111,'Intéressant. Je crois que personne ne m''a jamais demandé de réaliser une commande sur mesure. La plupart du temps, je fabrique des armes humbles et fonctionnelles, à ma façon. Ce n''est pas grand-chose, mais c''est un travail honnête, et je ne recherche ni les honneurs ni la gloire.$B$BJe veux bien essayer, mais pourquoi venir me voir pour ça ? Il y a plein de forgerons à Fossoyeuse qui acceptent ce genre de commandes.'),
(95118,'Vous vous en êtes occupé$g:e; ? Bien ! Je suis sûr que d''autres reviendront bientôt, mais au moins j''aurai un peu de calme d''ici là.'),
(95119,'Bien joué, $n. Merci.'),
(95120,'Merci, $n.'),
(95121,'Merci, $n.'),
(95122,'Je vois que vous n''avez pas peur de vous salir les mains. J''aime ça.$B$BGrâce à vous, tout se met en place pour qu''on règle leur compte à ces vauriens une bonne fois pour toutes.'),
(95123,'<Whizzbuzz laisse échapper un sifflement surpris.>

Ouah, ils sont énormes ! J''ai hâte d''allumer ces petites merveilles et d''envoyer ces pirates au septième ciel !'),
(95124,'Pour être honnête, je n''étais pas sûr que vous surviviez à un accrochage avec Lamora. Faut croire que vous êtes du solide !

Si un jour vous avez besoin d''un service, vous pouvez compter sur ce vieux Whizzbuzz. Et puis, je ferai peut-être appel à vous aussi si j''en ai besoin !

<Le maître des quais Whizzbuzz vous fait un clin d''œil avec un sourire en coin.>'),
(95125,'Cette lame est mon plus bel ouvrage, et j''espère qu''elle vous servira bien dans vos voyages. Merci encore pour cette occasion.$B$BAka''Magosh, $gmon ami:mon amie;.'),
(95126,'<Trevan prend la lame et l''examine attentivement.>$B$BCela fera parfaitement l''affaire, Alteä. Je savais qu''Ott avait en lui de quoi créer quelque chose de vraiment grand.$B$BIl ne reste plus qu''à tuer cette bête. Parlez à Lumina quand vous serez $gprêt:prête;.'),
(95140,'Merci, $n. Banon peut désormais reposer en paix.$B$BSi vous le permettez, je crois pouvoir imprégner votre lame fraîchement baptisée dans le sang d''un peu de la magie de mon peuple.$B$B<Les yeux de Lumina Chantevent se mettent à briller d''un bleu éclatant tandis qu''elle touche la lame ensanglantée que vous tenez.>$B$BC''est fait. C''est peu de chose, et je pourrais difficilement améliorer une lame aussi magnifique. Quoi qu''il en soit, je prierai les vents pour qu''elle vous serve bien, $C.'),
(95141,'Bien joué, $n. Merci.'),
(95143,'Bien joué, $n. Merci.'),
(95144,'Un colis de mon vieux copain Fizzgrimble ? Exactement ce que j''attendais !

Vous ne l''avez pas secoué, penché, ni fait de mouvement brusque en le transportant, hein ?

Ça vous dérangerait de vous retourner pendant que je regarde à l''intérieur ? Je ne voudrais pas que vous gâchiez la surprise.'),
(95147,'Bolain est allé où ?? Ce fils de... Je lui avais dit de ne pas y aller seul.$B$BOn dirait que certains des nôtres sous-estiment encore ces satanés gnolls. Le chevalier-commandant voudra en être informé immédiatement.'),
(95148,'C''est une triste nouvelle, mais elle n''a rien de surprenant. Depuis des années, les gnolls infestent ces terres.$B$BÀ notre arrivée, les batailles faisaient rage à travers les collines et les plaines basses, en escarmouches incessantes. Ce n''est qu''après de lourdes pertes que nous avons pu nous remettre et tenir notre position.$B$BJe veillerai à ce que Dalton et ses hommes reçoivent des rations et des armes supplémentaires, et, pour le moment, des fantassins. Nous ne pouvons pas risquer que les gnolls percent à nouveau notre territoire.'),
(95156,'Merci, $n.'),
(95161,'Oh non...$B$BC''est gentil à vous d''avoir apporté ceci, mais je ne crois pas que Jeremy soit prêt à le voir. La matrone Nightingale m''a dit que mon petit Jeremy n''a pas dit un mot depuis l''attaque de Lordaeron, et je n''ai pas l''intention de le brusquer maintenant. Lui montrer ceci ne ferait que lui causer plus de peine.$B$BNe me regardez pas comme ça. Je ne lui cacherai pas son passé, mais il a besoin de temps pour guérir. Je le lui donnerai quand il sera plus grand. Merci d''être passé$g:e;, mais je crois qu''il est temps pour vous de partir.'),
(95162,'Bien joué, $n. Merci.'),
(95163,'Ça devrait être le dernier. Il va falloir que je répare la barrière, mais un bon coup de pied au derrière convaincra ces petits porcelets de ne plus filer.'),
(95183,'Ça bons cailloux ! Hamur faire petite arme pour petite créature.'),
(95184,'Merci, $n.'),
(95189,'Bien joué, $n. Merci.'),
(95194,'C''est Shaw qui t''envoie, alors ? Bien. Je me demandais si Renzik avait seulement reçu mon message. Viens, c''est pas prudent de parler ici.'),
(95195,'Vous avez eu raison de me les apporter. Quand Lordaeron est tombé aux mains du Fléau, beaucoup de gens ont fui pour se réfugier ici, à Hurlevent. Il reste sans doute peu de monde pour réclamer ces insignes.$B$BVotre dévouement envers Hurlevent est à saluer, $n. Je vais commencer tout de suite à remettre ces insignes aux proches.'),
(95196,'Voilà où on en est, $C. J''ai besoin que tu te faufiles dans cette tour pour découvrir ce que tu peux. Qu''est-ce que t''en dis ?'),
(95204,'<Oran mord dans l''écusson pour s''assurer de son authenticité.>

Ça alors. Une authentique relique de notre foyer. Presque intacte, en plus. Il faudra faire très attention avec celle-ci.

Merci de nous aider à restaurer notre histoire, $c. Je veillerai à ce qu''on en prenne grand soin.'),
(95212,'Ces peaux feront d''excellentes selles. Vous faites honneur à l''Alliance, $c !'),
(95213,'<Le nain pâlit en voyant le tonneau vide.>$B$B... Où avez-vous trouvé ça ?'),
(95214,'Ça devrait être toute la poudre volée. Merci, $c.$B$BAcceptez cette récompense, je vous prie, et... je vous serais reconnaissant de ne parler de ce petit incident à personne.'),
(95216,'Vous l''avez tué ??$B$BHmpf. Heureusement pour vous, il devrait y avoir assez d''ichor pour en reconstituer les propriétés. Vous ne tenez pas à devenir l''ennemi de la Société royale des apothicaires.$B$BHors de ma vue !'),
(95217,'Vous êtes plein$g:e; de ressources, $n.$B$BMaintenant, écoutez bien : je ne le répéterai pas !'),
(95218,'Oh, Daythor...

Voilà la part des batailles sans fin dont on entend rarement parler : le tourment de ceux qui y ont pris part, surtout ceux qui ont vu des choses horribles et dont l''esprit continue d''errer... et de s''interroger...

Il est comme ça depuis si longtemps. Peut-être pouvons-nous faire quelque chose pour apaiser son esprit, ne serait-ce qu''un instant.'),
(95219,'Merci, $n.'),
(95248,'Ouais, on est au courant pour les survivants du village.

Fandral nous a donné des instructions précises pour ne pas avoir affaire à eux.

Non, je ne sais pas pourquoi. Fandral dit beaucoup de choses avec lesquelles je ne suis pas d''accord. Non pas que je suive toujours les règles... il m''est arrivé de déposer un peu de nourriture juste à l''extérieur du village quand personne ne regardait.

Mais il ne nous laisse pas les aider à descendre de la montagne. Il ne veut pas qu''ils « interfèrent » avec ce qui se passe ici. Je suppose qu''il a d''autres projets.'),
(95254,'Vous l''avez découpé à même la carcasse ? Impressionnant ! Un peu de beurre et une pincée de mes épices secrètes, et ce sera délicieux !'),
(95260,'Un monstre marin... ? Attendez ! Alors vous l''avez <hic> vu aussi !?'),
(95261,'<Argo plaque une main sur sa bouche à cause de l''odeur.>

Beurk... beau travail, matelot. Maintenant <hic> range-moi ça avant que je sois encore malade...'),
(95263,'<Vous tendez la note à Sully et son visage s''assombrit à sa lecture.>

Merci, $C. C''est une terrible nouvelle.'),
(95264,'<Shaw lit les mots sur la page, mais laisse paraître peu d''émotion.>$B$BJe... vois. Merci de m''avoir apporté ces informations. Je m''en charge à partir d''ici, $C.$B$BJ''insiste vivement pour que vous gardiez cela pour vous. Si la nouvelle se répand avant que nous soyons prêts, cela tournera mal pour les habitants de Hurlevent.$B$BAussi mauvaise que soit cette nouvelle, vous avez rendu un immense service à Hurlevent, et il ne sera pas oublié. Tenez, je vous en prie, acceptez ceci en modeste témoignage de la reconnaissance du SI:7 pour vos services.'),
(95267,'Quoi... t''as vraiment réussi !? Ha ha ha !

<Argo attrape maladroitement la tête de la créature et la regarde dans les yeux.>

Ouh là <hic>, quelle beauté ! J''crois que j''vais la mettre direct sur la <hic> poupe ! C''est ma tournée ce soir, l''ami !'),
(95273,'<Fennar renifle l''outre avec hésitation.>

Cette eau est viciée, comme nous le craignions.

Merci de ce que vous nous apportez, et de nous donner l''occasion d''en tirer des leçons.'),
(95278,'Quand j''étais enfant, Da''grosh cherchait à nous inspirer, moi et les autres jeunes de notre village : un jour, nous deviendrions tous de grands guerriers de la Horde et nous sauverions notre peuple d''un danger imminent.$B$BMaintenant, il semble que cette occasion soit venue.'),
(95283,'C''est Eitrigg qui t''envoie ? Qu''est-ce qu''il veut, ce vieux loup ?'),
(95284,'Oui... je suis un Kor''kron.$B$BEt toi... $C. Tu viens d''être $genrôlé:enrôlée;.'),
(95285,'Le reste des détails de notre mission est confidentiel, et c''est tout ce que tu as besoin de savoir. Alors, es-tu $gprêt:prête; à faire ton devoir envers ton chef de guerre ?'),
(95288,'Bien joué, $n. Merci.'),
(95293,'Un cadeau de Friz ? Elle doit savoir quand elle est battue, harharhar !$B$BC''est quoi, ce tic-tac... ?'),
(95294,'Capitaine qui ? Enfin, qui qu''il soit, on dirait que vous avez tous les deux appris ma prochaine leçon importante.$B$BNe me trahissez jamais.'),
(95295,'C''est pas tous les jours qu''on reçoit un visiteur du port de Mèche-poudre. C''est une sacrée trotte !

J''devine que si t''es venu$g:e; jusqu''ici tout$g:e; seul$g:e;, t''as pas trop besoin de caravane, hein ? Qui t''envoie, alors ? Friz ?'),
(95296,'Pas question que je te laisse entrer dans ma ville sans avoir vérifié ta cargaison.

<Le maître des quais s''éclaircit ostensiblement la gorge sans vous quitter des yeux.>

Pas. Question.'),
(95309,'Alors Ulka a survécu et t''a envoyé$g:e; ici après moi ? Tu l''as trouvée entourée de cadavres ? Ulka fait honneur aux Kor''kron, et je veillerai à ce qu''elle reçoive une promotion sur le terrain quand nous en aurons fini ici.

Mais nous ne pouvons pas encore partir. Notre mission n''est pas terminée.'),
(95312,'Bienvenue, bienvenue, $gl''ami:l''amie; ! Tu viens participer à la célèbre arène de Gadgetzan ?'),
(95315,'Ça vient de tout là-haut dans le nord ? Je n''arrive pas à croire que quelqu''un ait enfin pris contact. Ça fait si longtemps qu''on essaie, on avait presque perdu espoir.

Je veillerai à ce qu''un de mes messagers porte une réponse rapide.'),
(95316,'Ha ! Je voyais les explosions d''ici. Ça va freiner ces mortels envahissants pendant un bon moment.

Bien joué, marche-terre, bien joué !

<Le corbeau pousse une série de croassements étranges dont vous comprenez qu''il s''agit d''un rire.>

Ne t''en fais pas, la terre finira par guérir. Tu as beaucoup fait pour lancer le processus, et pour cela, la montagne et moi te remercions.'),
(95317,'<Le corbeau semble de moins en moins enthousiaste à mesure que vous détaillez vos découvertes sur les expériences, au point de prendre un air ennuyé.>

Vous autres marche-terre utilisez TANT de mots pour décrire les choses. Dans quel but, je me le demande ? Un simple résumé de leurs méfaits suffit, et pourtant ils les consignent avec tant de détails. Vous, les mortels, êtes une énigme, toujours à fourrer votre bec là où il ne faut pas.

Ce qui compte maintenant, c''est comment nous allons les arrêter, et j''ai une idée. Je trouverai plus tard une haute falaise d''où jeter ces notes.'),
(95318,'À voir ce regard plus que meurtrier et le sang sur tes vêtements, je dirais qu''il y a moins de ces imbéciles du Règne cendré qu''avant !

Bien.

Voyons maintenant si tu peux t''occuper de quelque chose d''un peu plus... consistant.'),
(95319,'Ouah, euh, pourquoi la plupart ont l''air si... visqueux ? Tu as dû les arracher à la crasse, ou quoi ?

Ah, c''est le cas ? Eh bien, ça explique tout.

<Gangrepichenette fouille parmi les cristaux que vous avez apportés, de plus en plus contrarié, jusqu''à tomber sur un cristal à la couleur plus uniforme qui brille légèrement.>

Ah HA ! Oui. Celui-ci. Je n''en reviens pas que tu en aies trouvé un en parfait état.

<Gangrepichenette ricane de plaisir.>

Celui-ci fera parfaitement l''affaire...'),
(95320,'Écoute, à première vue, tu n''es pas $gami:amie; avec ces pitoyables ersatz de démonistes.

Tu veux des infos ? Eh bien moi, je veux me venger, et ma liberté, évidemment.

Passons un marché.

Tu m''aides à sortir, je te donne des informations, et il se trouve qu''au passage on démantèle leurs opérations. Pas mal comme offre, non ?

<Gangrepichenette vous adresse un sourire huileux.>

Alors, qu''en dis-tu, mortel ? Tu veux connaître les sombres secrets du Règne cendré en échange de quelques tout petits services ?'),
(95321,'D''accord, t''as gagné ! J''ai parié tout ce que j''avais sur ces combats pour rembourser Friz, et j''ai tout perdu !

Mais je peux pas lui rendre ses affaires. Faut que tu m''aides !'),
(95322,'La KapitalRisk ? Et le coffre était vide ?

Ces sales tricheurs ont volé mon argent ! Je savais que traiter avec ces bons à rien de pirates, c''était mauvais pour les affaires ! Personne ne revient sur un marché avec Ruzzgot sans en payer le prix.'),
(95325,'<Un registre couvert de graisse, rempli de notes sur les transactions entre la KapitalRisk et ses associés.>'),
(95326,'Voilà qui est mieux ! Si on ne peut pas confier une livraison à un caravanier, qu''est-ce qu''il lui reste ?

Dis donc, t''aurais pas besoin d''aide pour expédier ça au port de Mèche-poudre, par hasard ?'),
(95327,'Content que tu sois enfin revenu$g:e;. T''en as mis du temps. Un jour, j''ai essayé d''ouvrir une route commerciale avec Baie-du-Butin, mais ça les intéressait pas. Faut croire qu''ils voulaient pas faire affaire avec un endroit appelé « port de Mèche-poudre ». Allez comprendre.

Bref, beau boulot, petit.'),
(95328,'Quel spécimen intéressant. De sous la forêt des Murmures, dites-vous ? Ce n''est un secret pour personne que cet endroit infâme est touché par le Vide.$B$BJe me réjouis de pouvoir explorer les mystères de l''ombre, $C. Permettez-moi de vous payer pour ce que vous avez trouvé.'),
(95329,'Ma situation ? Il n''y a pas grand-chose à signaler. Les plaines grouillent d''orcs, comme toujours, et la seule aide que Demar semble vouloir m''envoyer, ce sont des bleus comme vous.'),
(95330,'Les Wheeler sont trop gentils !

Cassandra a raison, on ne mange pas grand-chose d''autre que de la viande et du pain par ici. Je veillerai à ce que tout le monde en ait sa part.

Merci pour le cadeau. Il faudra que je lui rende la pareille un de ces jours.'),
(95378,'<Gangrepichenette ricane de plaisir.>

Tu as réussi ! Ah, j''entendais les cris d''ici. Ces mortels envahissants ont eu ce qu''ils méritaient.

Ce que vous méritez TOUS.

<Les yeux de Gangrepichenette se plissent dangereusement, sans que le sourire ne quitte son visage.>

Mais il sera temps pour ça plus tard. J''ai déjà les prochaines étapes en tête.'),
(95379,'Comment ça, tu n''as pas trouvé sa pierre d''âme ?!$B$BNon, non, non, NON !! Tu m''as déçu ! Il s''est ÉCHAPPÉ. Imbécile, il va ressusciter !$B$B<Gangrepichenette bouillonne un instant avant de se calmer.>$B$BNon. Ce n''est qu''un simple contretemps. Une fois que tu m''auras libéré, je le retrouverai moi-même. Au moins, dans cet état, il sera très affaibli, et la protection est brisée.$B$B... Oui, peut-être que cela jouera en ma faveur. Inutile de lui accorder une mort rapide.'),
(95380,'Bien, bien !

La moitié du plan est accomplie ! Mais tu devrais peut-être d''abord te rouler dans l''herbe pour enlever toute cette vase ?

Non ?

Comme tu veux. Au moins, tu te fonds un peu parmi les limons maintenant.'),
(95383,'Salut, ma belle ! Friz sait livrer, hein ? Et regardez-moi la qualité de ces trucs.

Quoi ? Hé, me regardez pas comme ça. Je vous ai pas dit de dépenser tout votre or à enfreindre la loi. En ce qui me concerne, cette cargaison a passé la douane. L''argent de Friz, par contre... ça, ça pourrait être un problème.'),
(95384,'Un parchemin étrange, tu dis ? Ouais, ça m''a l''air d''être de la magie de premier choix. Du BON matos. Merci de l''avoir apporté, $gl''ami:l''amie;. Prends ça pour ta peine.

Bon, voyons voir comment traduire ce fouillis et le recopier dans mes archives...'),
(95385,'Un parchemin magique ? Ça alors, c''est mon jour de chance ! Je vais juste recopier ces runes dans mes travaux, et tu seras aux premières loges pour l''avènement d''un nouvel ingénieur légendaire. Mais t''approche pas trop, je voudrais pas avoir à te verser des droits... euh, je veux dire, je voudrais pas que tu te blesses.'),
(95417,'<L''ogre gît, mort, au milieu d''un cercle de runes sombres. Il semble avoir été submergé par les pouvoirs du rituel du Marteau du crépuscule.>'),
(95418,'Tiens, tiens. On dirait que cette grotte n''était pas notre seule surprise.$B$BVous avez réussi à convaincre l''un des ogres du Marteau du crépuscule de déserter ? Et il a parlé d''autres de son espèce ? Nous devons agir immédiatement.'),
(95420,'Toi écraser Chogg''Zac ? Petite chose montrer puissance.

Toi vouloir quoi à Clugfist ?'),
(95424,'Petit $R montrer force. Sol trembler avec Crépuscule mort. Moi sentir d''ici !'),
(95425,'Cogne-crâne appartenir à vrai ogre. Un jour, Clugfist choisir nouveau champion.'),
(95426,'Excellent travail, $n. Le réapprovisionnement prendra du temps, et encore, si leurs caravanes arrivent ici sans encombre.'),
(95427,'Petit Skyborne tuer Chogg''Zac ?$B$B<Clubtoe pousse un mugissement triomphal qui résonne dans les grottes.>$B$BClubtoe fini casser cailloux pour petits ! Clubtoe fini perdre amis ! Moi plus Crépuscule !'),
(95428,'Bien joué, $n. Merci.'),
(95431,'<Crag''rog lève sa masse pour attaquer, puis vous regarde de plus près.>$B$BAttends... Crag''rog connaître toi. Toi combattre pour Clugfist !'),
(95432,'Nous libérer beaucoup d''ogres. Ça bien. Nous tuer ogres faibles et lâches. Ça mieux.

Plus qu''un seul ogre lâche.'),
(95433,'Morg mort ! Petit $R plein de ruses. Clugfist aimer toi.$B$BMarteau du crépuscule s''écrouler sous puissance de Bolder''ok. Nous libérer ogres !'),
(95454,'<Il semble qu''une force plus grande tire les ficelles que le dragon mineur que vous venez d''abattre. Il est temps d''aller informer le commandant Folkar de ce que vous avez appris.>'),
(95472,'Il a fait QUOI ? Cette petite fouine !

<Friz roule la chemise en boule et la piétine.>

Nouvelle leçon, larbin ! Ne te fie jamais à une promesse, et fais-toi toujours payer à la livraison.

Bon, voilà ta part des bénéfices. Non. Je t''en prie. Tout est à toi, j''insiste.'),
(95483,'Bien joué, $n. Merci.'),
(95508,'Eh bien, on dirait que nous sommes tous en vie. Je... savais qu''un jour cela finirait par me rattraper. Je vous suis redevable pour votre aide aujourd''hui.$B$BTenez, prenez ceci. Ce n''est pas grand-chose, mais c''est bien le moins que je puisse faire.$B$BBon voyage, $C.'),
(95511,'Excellent, $N. Je vois dans vos yeux que vous avez fait votre choix.$B$BJe suis si heureuse de pouvoir vous confier l''un de nos sabres. Je dois dire que celui que vous avez choisi semble déjà vous apprécier. J''espère que vous prendrez bien soin de lui, et lui de vous.$B$BPuissiez-vous tous deux parcourir le monde avec la bénédiction d''Élune.'),
(95534,'Il y avait donc un élémentaire de feu qui vivait dans les vieux soufflets de Strahnbrad ? Le vrai mystère, c''est comment il est arrivé là, j''imagine. Quoi qu''il en soit, beau travail. Vos efforts seront récompensés.'),
(95561,'Merci, $n.'),
(95562,'Il est mort ? Vous avez tué les ogres ?

Vous avez fait ce qu''il fallait, $n. Maintenant, sortons d''ici.'),
(95568,'Merci pour votre aide. Chaque graine renferme l''étincelle d''une vie nouvelle. Même si la destruction d''Archimonde a fait pleuvoir la corruption sur la montagne, la nature peut se rétablir.'),
(95569,'Je vais garder ces œufs au chaud et les faire éclore. Une fois nourris et grandis, je les relâcherai dans la nature. J''espère que la lente guérison de la montagne leur offrira des endroits où bâtir leurs propres nids.'),
(95601,'Petit Skyborne pas devenir violet ! Hourra !$B$BMais... où amis ?'),
(95602,'Clubtoe sentir mieux déjà ! Toi casser beaucoup images brillantes ? Autres fâchés ?'),
(95603,'Vous êtes une bonne âme, $gguerrier:guerrière;. Merci.'),
(95611,'La vie est précieuse et ne doit pas être gaspillée. Tout ce qui nous aide à vivre se perpétue à travers nous.

Maintenant, vous aussi faites partie de la montagne. Vous êtes entré$g:e; dans son cycle, et elle fait partie de vous.

Merci d''avoir montré du respect. Notre monde a connu bien des tourments. Ces gestes simples nous rappellent qu''il y reste de la place pour la vénération.'),
(95613,'Ils feront merveilleusement l''affaire. Merci encore pour votre aide, $n.'),
(95621,'Ils cherchent donc un déserteur... Eh bien, il semble que le passé ait fini par me rattraper.'),
(95643,'Vous avez réussi à abattre bon nombre de ces bêtes. Le Marteau du crépuscule va vaciller sous ses pertes aujourd''hui.'),
(95646,'C''est pire que je ne le craignais. Une énergie ancienne s''éveille. Il serait très sage d''avertir vos excavateurs enthousiastes d''arrêter de creuser, pour leur propre sécurité.'),
(95663,'L''arrivée d''une poignée de courageux ? Surveillez votre langage.'),
(95682,'Ne m''en veux pas de t''arracher ça des mains.

J''ai reconnu ce gribouillis orc. Alors ils espèrent apaiser Rend ? Un effort vain et inutile.

Peu importe, c''est un renseignement très précieux que la Dame noire devra examiner.

Tiens, je n''emporterai rien de tout ça avec moi. Et ne parle pas de la mission, grunt.'),
(95697,'Regardez-moi ce persillé ! Qu''est-ce qu''elles mangent, là-haut ? Merci d''avoir fait tout ce chemin aller-retour pour nous. Si ça ne vous dérange pas d''attendre, on va vous en cuisiner tout de suite, offert par la maison, bien sûr !'),
(95737,'Llana doit se demander où sont les graines d''herbe que j''avais promis de faire rapporter par mon mari ! Ça me rassure de savoir qu''elle s''inquiète autant que moi. Ce doit être quelque chose dans le site de fouilles lui-même que nous ressentons toutes les deux.'),
(95748,'Excellent, c''est exactement ce qu''il me faut. J''ai déjà lu cette tablette, mais c''était quand j''étais un jeune troll. Bien des lunes ont passé depuis, et ma mémoire n''est plus ce qu''elle était.'),
(95766,'Alors, un marche-terre, hein ? Et c''est l''un des anciens qui t''envoie à moi ? Évidemment !

<Le corbeau semble se redresser un peu, avec l''air aussi suffisant que possible pour un oiseau.>

Si les anciens ont jugé bon de t''envoyer à moi, c''est que tu as déjà prouvé que tu es digne de m''aider sur cette partie de la montagne.

Je suis peut-être un être d''une grande intelligence et d''une grande majesté, mais même moi j''aurais bien besoin d''une aile avec tous les problèmes d''ici. Qui sait, si tu te montres assez utile, je ferai peut-être de toi mon aile droite !'),
(95769,'Ça, c''est génial ! T''es vraiment doué$g:e; pour la garniture. Maintenant, moi va rapiécer tout c''qui a besoin d''être rapiécé !

Ça va être merveilleux d''avoir à nouveau des couvertures propres et des vêtements frais !'),
(95770,'<Kin''weelay écoute attentivement votre description de ce que vous avez vu.>

Tu es sûr$g:e; d''avoir vu les nagas entrer et sortir de cette caverne en ruine ? Mais que pourraient-ils bien chercher ?

Peut-être est-ce lié à I''lalai, après tout. Si c''est le cas, ce pourrait être la découverte du siècle, $n ! La Cité perdue est un lieu de mythes et de légendes depuis aussi longtemps que les trolls s''en souviennent.

Mais maintenant, il est possible que le mythe soit réalité. Il n''y a pas de temps à perdre, nous devons enquêter.'),
(95771,'Il est clair que vous êtes un grand combattant. Pourtant, une telle force est gâchée au service de la Lumière. Il existe des pouvoirs au-delà de ce que les frères de la cathédrale peuvent vous montrer. Des pouvoirs de l''ombre, et des damnés. Peut-être qu''après avoir assez vu le monde, vous finirez par le comprendre, comme moi.$B$BTenez, prenez ceci. On me l''a transmis comme je vous le transmets maintenant. Peut-être qu''un avant-goût de ce pouvoir changera votre point de vue.'),
(95772,'Bien joué, $n. Merci.'),
(95773,'Bien joué, $n. Merci.'),
(95775,'<Les mains de Kin''weelay tremblent quand vous lui tendez les estampages.>

C''est du zandali ancien, mais c''est encore lisible, même pour moi. Ces quatre tablettes parlent de la cité antique, mais je n''avais jamais entendu ce récit.

Pas plus que je n''avais entendu parler du loa des Marées. Je croyais que tous les serpents représentés sur les bords des tablettes étaient le loa Hethiss, mais à ma connaissance, son avatar n''a ni capuchon de cobra ni nageoires.

Se pourrait-il alors que ce soit une représentation du loa des Marées ? On dirait presque plutôt un serpent de mer.'),
(95776,'Bien joué, $n. Merci.'),
(95786,'Frère Nimetz vous a envoyé$g:e; depuis Strangleronce ? Vous avez fait un sacré trajet, alors. Ce doit être une affaire d''une certaine importance.

Venez, dites-moi ce qui vous amène jusqu''à Austrivage.'),
(95787,'Quatre nouvelles tablettes ! Voilà vraiment une fantastique nouvelle.

Mon zandali ancien est un peu rouillé, mais ces légendes semblent faire référence à une... entité appelée le loa des...

<Le maître des traditions Dibbs plisse les yeux sur le parchemin.>

Marées ? Je... je ne connais pas ce titre ! Merveilleux, $n ! Nous sommes peut-être tombés sur un nouveau loa !'),
(95788,'Je ne suis pas mage, mais même moi je vois à quel point ils diffèrent des fétiches que j''ai examinés auparavant. Leur fabrication est plus complexe à certains égards, mais plus simple à d''autres. Ils semblent aussi représenter une sorte de grand serpent de mer.

Fascinant.

Avec ce que vous m''avez dit des morts-vivants errants, des pirates envahisseurs, des rituels de sang et des forces nagas qui convergent tous vers les ruines, il semble qu''I''lalai soit désormais un foyer de nombreuses magies qui tourbillonnent ensemble.

Cela demande assurément une étude plus approfondie.'),
(95789,'Bien joué, $n. Merci.'),
(95791,'Bien joué, $n. Merci.'),
(95792,'Formidable travail, $gguerrier:guerrière;. Dès que ma petite entreprise minière fera des bénéfices, promis, je te donnerai ta part !'),
(95793,'Vous persévérez.

Peut-être que la repousse recommence.'),
(95795,'Ah non...$B$B<Il enfouit la tête dans ses mains et sanglote.>$B$BJ''aurais dû partir avec eux. Une bonne partie de ce que je forgeais était pour lui, je lui préparais une surprise, mais elle n''était pas prête quand il est passé chercher des affaires pour son voyage.$B$BMaintenant que c''est fini, je n''ai pas le cœur de reforger ni de vendre quoi que ce soit.$B$BVous pouvez prendre ceci. C''est bien le moins que je puisse faire pour vous, qui m''apportez cette sombre journée.'),
(95798,'Ma parole ! La quantité de magies différentes et contradictoires qui tirent sur ce fétiche est remarquable. C''est une très bonne chose que vous me l''ayez apporté.

Entre de mauvaises mains, cela pourrait être très dangereux si on ne le manipule pas avec une extrême prudence.

Merci de l''avoir apporté jusqu''ici, $c. J''enverrai rapidement mes conclusions au maître des traditions Dibbs.'),
(95799,'Ah, le maître des traditions Dibbs ne manque jamais de m''apporter des choses du plus grand intérêt. Même si mon domaine d''étude n''est pas centré sur les trolls, j''apprécie sincèrement sa passion.

Voilà une splendide nouvelle. Je vais réunir une équipe pour partir sur-le-champ vers cette cité perdue d''I''lalai !'),
(95803,'Je ne doute pas de la sincérité de Danitha ni de son désir de gagner une place pour les vôtres parmi les Réprouvés. Cependant, je soupçonne que ce n''est pas la dernière fois que nous verrons l''un de vos frères ou l''une de vos sœurs devenir fou et retourner la lumière contre son propre peuple.$B$BIl se peut qu''un jour je décide que tolérer votre ordre bâtard ne sert plus les intérêts des Réprouvés. Je vous suggère de continuer à servir votre peuple avec zèle.$B$BNous vous surveillerons.'),
(95805,'<Tandis que vous videz l''encens dans le feu, son parfum flotte autour de vous, ne vous laissant que la bourse vide et un subtil sentiment d''accomplissement.>'),
(95809,'Mon Dieu, ça a l''air terrible !$B$BPar la Lumière, je suis reconnaissante qu''il soit parmi les survivants.$B$B<Elle serre le cœur de roseau tressé contre le sien.>$B$BJe vais lui préparer un repas copieux. Merci de m''avoir apporté ceci. J''aimerais vous offrir quelque chose en gage de notre reconnaissance.'),
(95810,'Ah, t''es allé$g:e; jusqu''au fond et t''as survécu pour le raconter ?! Voyons ce que tu rapportes là.$B$BEh bien, vu ce que t''as traversé pour me le ramener, je crois que ton artefact mérite un certain respect.'),
(95816,'Bien joué, $n. Merci.'),
(95819,'Bien joué, $n. Merci.'),
(95820,'C''est l''heure d''une nouvelle fournée de panneaux, à ce que je vois. Pas de problème, vous n''êtes pas $gle premier:la première; que Jornah m''envoie, et j''espère pas $gle dernier:la dernière; !$B$BLaissez-moi un instant pour me rappeler ce qu''il nous faut.'),
(95882,'Le maître éclaireur est mort, alors ? Presque dommage que vous ayez dû le tuer. Il méritait d''errer aveugle à travers le monde après tout ce qu''il a vu.$B$BBeau travail, $n. Les Riverglades sont désormais d''autant plus sûres à traverser pour la Horde.'),
(95883,'<L''âme torturée libère une énergie immonde en présence de la pierre d''offrande.$B$BIl semble que vous soyez plus près d''accomplir le rituel.>'),
(95885,'<La pierre d''offrande est désormais inerte. Il semble que votre rituel l''ait vidée de son pouvoir. Dans quel but, vous l''ignorez, mais c''est terminé.$B$BLa pierre brute se fissure et s''effrite, désormais privée de raison d''être.$B$BQuelque chose scintille parmi les débris...>'),
(95912,'Bien joué, $n. Merci.'),
(95913,'Merci, $n.'),
(95924,'Bien joué, $n. Merci.'),
(95926,'Ah, excellent ! C''est un beau spécimen.

La Société royale des apothicaires vous remercie pour vos... contributions à nos connaissances.

Que la Dame noire veille sur vous, <Class>.'),
(95928,'Fascinant. Je vais commencer à les étudier tout de suite.

Avec le temps, nous pourrons peut-être comprendre comment les éléments et les créatures de cette « terrasse du Façonneur » se sont influencés mutuellement.'),
(95934,'Merci, $n.'),
(95935,'Mon Dieu, et moi qui croyais qu''on n''avait que des gnolls à craindre là-haut dans les collines !$B$BCela dit, je suppose que c''est désormais vrai, vu que vous m''avez apporté cette tête. Je devrais sans doute vous remercier.$B$BBeau travail, $gsoldat:soldate;. Vous avez fait preuve d''un vrai cran.'),
(95936,'Ah, je vous envie, $n. Mesurer ma lame à un tel adversaire aurait été grisant.$B$BMais j''honore votre victoire ! Vous avez fait preuve de bravoure et de force, et vous nous avez protégés d''une menace redoutable.$B$BBeau travail, $gmon frère:ma sœur; d''armes !'),
(95943,'Merci, $n.'),
(95955,'Impressionnant, man. T''as l''étoffe d''un vrai chasseur de têtes. Oublie pas le vieux Tan''jani quand tu seras célèbre, haha !'),
(95957,'<Gray prend la boisson et l''avale d''un trait. Bientôt, il se met à tousser, s''étouffant avec le mystérieux liquide.>$B$BC''est quoi, ça ? Vous essayez de me tuer ? Bon, bon, je vous écoute. Qu''est-ce que vous voulez ?'),
(95961,'Bien joué, $n. Merci.'),
(95975,'Oh, elles sont ravissantes ! C''est Gray qui les a prises pour moi ? Il est toujours si rayonnant. Pas étonnant que notre petite Emma ici présente s''ennuie autant de lui. Elle sera si heureuse quand il rentrera.

Pas vrai, Emma ? Papa rentre bientôt ! Dis papa. Papa.

<Le bébé arrête de pleurer et régurgite sur ses couvertures.>

C''est un début. Merci pour tout, $n. Vous avez été une vraie bénédiction. Venez nous voir quand vous voulez !'),
(95983,'<Cornelius passe ses doigts sur les marques laissées sur le crâne. Ses sourcils se froncent de plus en plus.>$B$BExactement ce qu''il me fallait... encore du travail. Vous m''avez mis dans un sacré pétrin, vous le savez ?'),
(95984,'Merci, $n.'),
(95986,'Ah, c''est bien ça ! Dans ce cas, bien joué.

Pour que les choses soient claires... nous sommes d''accord que cette affaire n''a pas besoin de remonter jusqu''à Demar, oui ? Je dirais que nous l''avons très bien gérée nous-mêmes.

Cet homme m''a déjà coincé ici. Je n''ai pas besoin qu''il m''accorde davantage d''attention.'),
(95988,'Ça ira. Et il en restera plein pour les autres clients. Vous vous rendez compte que les ogres adorent cette lavasse ?'),
(95991,'Bien joué, $n. Merci.'),
(95999,'Excellent travail, $n ! L''incinérateur Gar''im se préparait à renforcer les défenses du donjon de Guet-de-Pierre. Avec cette victoire, nous pourrions bien réussir à reprendre le donjon !'),
(96003,'Stupéfiant. Je vais partager nos découvertes avec les autres. Le moment est peut-être venu de reprendre la région une bonne fois pour toutes.'),
(96009,'Merci, $n.'),
(96010,'Les cristaux sont en un peu plus de morceaux que je ne l''imaginais, mais il semble que tout y soit. Je vais les garder pour le moment. Merci, $n.

Votre prochaine étape sera de rassembler du mana assez malléable pour servir à la fois de liant pour les morceaux brisés et de conduit pour que les lignes telluriques y déferlent ensuite.

C''est un procédé tout à fait remarquable, mais rassembler le mana risque d''être contraignant.'),
(96015,'Je ne sais pas dans quelles histoires politiques on s''est fourrés, mais un ogre mort, c''est toujours une victoire pour moi. Si on les garde déstabilisés, ils n''auront pas le temps de se remettre.'),
(96018,'Je vois que vous avez réparé les pylônes avec succès. Comment aurais-je pu ne pas le remarquer ?

<Mordent désigne le ciel d''un geste, son regard suivant brièvement cette direction. Lorsque son attention revient sur vous, il hausse un sourcil en remarquant votre enthousiasme apparemment moindre.>'),
(96025,'Vous vous êtes assurément taillé une sacrée réputation ici. C''est un plaisir de vous rencontrer enfin.'),
(96026,'Ça très lourd ! Maintenant, moi écraser bons cailloux avec cailloux lourds !

<Hamur réduit en poussière les pierres que vous avez rassemblées, ne laissant que les pierres de lest.>

Ça bon pour écraser. Voilà pour toi.'),
(96031,'Et voilà, votre propre tente de camp. La plupart des gens n''aiment pas trop qu''on monte des tentes au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(96044,'Et voilà, vous pouvez désormais fabriquer votre propre meule à aiguiser. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(96046,'Et voilà, vous pouvez désormais fabriquer votre propre magnétite. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(96047,'Et voilà, vous pouvez désormais fabriquer votre propre trousse de premiers soins. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(96050,'Et voilà, vous pouvez désormais fabriquer votre propre bocal à poissons. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(96063,'Merci, $n.'),
(96067,'Bon sang, vous vous êtes vraiment donnés à fond, tous les deux ! Je n''aurais pas pu rêver meilleur spectacle, et en plus j''ai pris d''excellentes notes.$B$BJe vais retaper ce vieux G45 et apporter quelques modifications au moteur. Il sera prêt à repartir en un rien de temps.$B$BTester, ajuster, tester, ajuster. Ainsi va la vie d''un grand inventeur.'),
(96075,'Bien joué. Mes acheteurs paieront bien pour ça. Profitez du butin !'),
(96076,'Bien joué. Mes acheteurs paieront bien pour ça. Profitez du butin !'),
(96077,'Oh, mon Dieu... Tout ce temps sans nouvelles... J''avais imaginé le pire, mais je ne voulais pas croire que ce soit vrai.

Mon pauvre Thomas, mon amour...

Merci de m''avoir retrouvée après tout ce temps. Ça a dû être tout un voyage de m''apporter ceci.

Grâce à vous, je peux enfin faire mon deuil. Thomas aurait voulu que cet anneau reste auprès de ceux qui continuent à se battre pour nous et pour notre avenir. Gardez-le, et souvenez-vous de lui pour moi.'),
(96078,'<Maître Gadrin écoute attentivement le récit de votre voyage et la façon dont vous êtes entré$g:e; en possession des gravures des tablettes d''I''lalai.>

C''était bien de la part de Kin''Weelay de t''envoyer ici. Je lui suis reconnaissant de s''intéresser autant à préserver et redécouvrir des parts de notre héritage ancestral perdues au fil des siècles. Nous autres Sombrelances ne nous sommes pas séparés des Gurubashi il y a si longtemps, à l''échelle des choses, tu sais.

Enfin, Kin''weelay m''a demandé de te donner ceci, en remerciement de tous tes efforts aujourd''hui.'),
(96081,'Merci, $n. Nous en aurons besoin très bientôt.'),
(96082,'Beau travail. Ça suffira pour l''instant.

Du moins jusqu''à ce que leurs blessures se rouvrent, ou que de nouveaux soldats soient amenés...

<Frère Lowley se masse les tempes un instant avant de reprendre son air stoïque.>'),
(96083,'Ah, c''est donc frère Lowley qui vous envoie ? Difficile de croire qu''il puisse se passer de bras. Cela veut dire que vous avez bien rempli vos devoirs.'),
(96084,'Ça a l''air... répugnant. Qu''est-ce qui pourrait causer ce genre de contamination ?'),
(96085,'Une tortue géante en décomposition ? Et nous buvions son... Je préfère ne pas y penser.$B$BPas étonnant que ces soldats aient été si malades.$B$BCe fut une enquête bien inhabituelle, mais vous l''avez menée avec sens du devoir et bravoure. Je dois vous en féliciter.$B$BQu''ils le sachent ou non, tous les habitants de Farholde vous doivent leur sécurité.'),
(96087,'Bien joué. Mes acheteurs paieront bien pour ça. Profitez du butin !'),
(96088,'Bien joué. Mes acheteurs paieront bien pour ça. Profitez du butin !'),
(96103,'<Neza passe ses doigts sur les marques laissées sur le crâne. Son sourire s''élargit à mesure.>$B$BDeux bonnes nouvelles. D''abord, c''est un crâne humain. Ensuite, une grande chasse nous attend.'),
(96104,'Belle trouvaille, $c. Il ne me faudra qu''un instant pour tailler ceci à la bonne forme.'),
(96105,'C''est bien le cas ! Bien joué !

Ces plaines sont une terre rude, $n. Vous vous êtes montré$g:e; plus rude encore.'),
(96107,'Bien joué, $n. Merci.'),
(96108,'Il y a là assez de venin pour tuer un kodo en quelques minutes, ou un humain en quelques secondes. Dans un cas comme dans l''autre, j''ai hâte de m''en servir.'),
(96109,'Des flèches, du poison et un carquois pour tout ranger. Vous vous êtes constitué un sacré équipement de chasseur.

Je vous en prie, prenez quelque chose en échange de votre travail. Que cela vous serve bien sur le terrain.'),
(96125,'Merci, $n.'),
(96126,'Vous avez la clé ! Excellent ! Je vous suis infiniment reconnaissant, $n.

Maintenant, sortons d''ici.'),
(96130,'Ôter la vie à une si belle créature est un triste événement, mais c''était nécessaire pour la sécurité de notre peuple. Je veillerai à ce que la fourrure ne soit pas gaspillée. Merci.'),
(96131,'<Ketharas vous prend doucement le bâton et la plume. Il tient la plume au creux de sa main un instant, ferme les yeux, puis fronce profondément les sourcils.>

Viens, <Class>, tu dois tout me raconter sur ce bâton que tu as trouvé.

Cette magie... Je sens que ce pourrait être le début d''un tournant très important pour nous, ici sur la montagne. Pour le meilleur, peut-être ? Plus probablement, je le crains, pour le pire.'),
(96137,'Ira ? Vous êtes sûr$g:e; ? On dirait que cette femme n''était déjà presque plus qu''un fantôme avant de mourir. Je suis surpris que vous l''ayez trouvée.$B$BSoyez assuré$g:e; que je prendrai grand soin de cette dague.'),
(96139,'Ce tome semble parler de la famille Valor. Je crois avoir entendu parler de certains d''entre eux. De braves gens. Pas sûr qu''ils méritent un livre entier.$B$BJe vais vous faire une copie du tome. Si vous voyez autre chose qui les concerne pendant vos voyages, je serai ravi de vous en débarrasser.'),
(96145,'Vous avez trouvé le sanctuaire d''Aviana, $gvoyageur:voyageuse;, et nous deux, le seigneur céleste Omnuron et moi, en sommes les derniers gardiens.

Les Aile-de-ver nous extermineraient s''ils le pouvaient, mais nous défendons ce lieu avec la grâce de la déesse du ciel. Son rêve vit à travers nous.'),
(96204,'Merci encore, $n. J''ai fait connaissance avec Trevan ici présent, qui, ai-je appris, vous a lancé$g:e; sur ma piste.$B$BJusqu''ici, au cours de mes voyages, j''ai entendu des choses... peu charitables sur les paladins. En tant qu''elfe shen''dorei touchée par le ciel voyageant en territoire de la Horde, je comprends sans peine à quel point l''intolérance et les préjugés peuvent facilement s''enraciner.$B$BVous et les vôtres avez une amie parmi les Façonne-vent.'),
(96209,'Qu''est-ce que c''est, petit mortel ? Une branche ? Comme c''est curieux...'),
(96222,'Bien joué, $n. Merci.'),
(96243,'La terre elle-même m''a prévenu que tu arrivais ! Oui, parfois, le feu qui brûle en nous suffit à nous faire traverser la neige sans même toucher le sol !'),
(96252,'Même s''ils ressemblent à de simples bracelets aux yeux d''un étranger, chacun de ces objets est une part précieuse de notre histoire, et une étape importante du passage à l''âge adulte d''une harpie. Seules celles qui sont devenues adultes peuvent porter des ornements.

Le sang étalé dessus me peine, mais il m''aidera à me souvenir de l''infamie qui s''est produite ici. J''espère que lorsqu''ils seront transmis à la génération suivante, le poids des vies perdues ne sera pas aussi lourd qu''aujourd''hui.

Merci, $c.'),
(96255,'Ouah, qu''est-ce qui t''est arrivé ? T''as une mine affreuse. Enfin, c''était déjà le cas, mais là t''as une mine encore plus affreuse, et t''es couvert$g:e; de gelée.

<Gangrepichenette écoute votre récit de la rencontre avec le limon et sourit.>

Vraiment ? Fascinant. J''imagine que le limon qui a dévoré le premier démoniste « maître des limons » a provoqué quelque chose, et que les os de démonistes ajoutés lui ont donné un peu de conscience ? Je me demande si leurs esprits ont fini par tous fusionner.

Enfin bref, je garde cette petite pépite dans un coin de ma tête pour plus tard.'),
(96259,'Merci pour vos services envers les habitants de cette terre. Il nous faudra peut-être du temps pour éliminer complètement l''infestation, mais vos efforts nous ont donné une solide tête de pont contre ces viles créatures.'),
(96262,'Excellent ! En plus de sentir merveilleusement bon, ces pommes de pin ont de nombreux usages, je t''assure, comme garnir son nid après un bon nettoyage. Ça lui donne un petit plus, tu vois ?

Elles seront aussi parfaites pour mon plan, mais j''y viendrai dans un instant.

Enfin bref, excellent travail, foule-sol ! Nous sommes presque prêts à passer à la deuxième phase.'),
(96264,'Intéressant. Les huttiers comptent inonder Mille pointes, hein ? Ces bêtes bonnes à rien n''ont jamais respecté les éléments. Avec un abus de cette ampleur, pas étonnant qu''on le sente d''ici.$B$BT''as bien fait de trouver la source de cette menace, $n, mais maintenant faut y mettre fin.'),
(96294,'C''est... des plus inquiétants. Pourquoi un druide serait-il derrière une couvée d''araignées dangereuses ? Qui ou quoi sont ce « Roi sauvage » et ce « Pacte » mentionnés dans cette lettre ?$B$BJ''en discuterai avec les druides du Cercle cénarien. Peut-être en sauront-ils davantage.$B$BMerci encore pour votre aide. Aussi inquiétante que soit cette information, nous dormirons mieux en sachant que la personne qui contrôlait ces viles créatures a été détruite.'),
(96302,'Je sens que l''absolution est accomplie. Nous pouvons tous respirer plus profondément, maintenant.'),
(96321,'<Le corbeau fait un bond en arrière quand vous sortez le bâton que vous avez trouvé pour le lui montrer.>

Par les étendues sauvages, qu''est-ce que c''est que ça ! Où as-tu trouvé une chose pareille ? Ça dégage toutes sortes de mauvaises sensations.

<Le corbeau se tait pendant que vous racontez votre histoire.>

Attends, une chouette ? Velician ? Impossible. C''est une demi-déesse. Elle ne peut pas simplement mourir. Il faut une puissance colossale ne serait-ce que pour blesser un dieu sauvage.

Cette histoire cache autre chose. Marche-terre, c''est vraiment grave. Heureusement, je connais justement la vieille-pierre qu''il faut pour nous aider.'),
(96322,'<Le corbeau semble perplexe pendant que vous racontez votre passage auprès de Gangrepichenette et ce que vous avez appris.>

Oh, non. La clé n''a pas marché ? Dommage. J''imagine que n''importe quelle vieille clé trouvée dans la terre n''est pas forcément la bonne, hum ? Mais qu''est-ce qu''un petit corbeau comme moi y connaîtrait ?

Et tu es sûr$g:e; qu''ils ont dit le mot « Blackthorne » ? Intéressant.

Enfin, deux démons d''une pierre, comme on dit. Il semble qu''on ait au moins endigué la menace pour le moment.

Bien joué, marche-terre. Je te proclame par la présente mon aile droite !'),
(96332,'Bien joué, $n. Merci.'),
(96334,'Bien joué, $n. Merci.'),
(96335,'Bien joué, $n. Merci.'),
(96337,'<Vous trouvez un coffre rempli de documents, de cartes et d''autres objets. Vous reconnaissez les insignes de Hurlevent, de Gilnéas, de Lordaeron, et d''autres sceaux d''apparence officielle qui vous sont inconnus.$B$BLa plupart de ces documents n''ont guère de sens pour vous. Vous voyez la carte d''un lieu appelé Kalidar, une peinture floue de ce qui semble être une ogresse, et un rapport d''expédition à moitié brûlé intitulé « A. Cratère ; Kalimdor ».$B$BTout cela ne vous dit pas grand-chose, mais ça pourrait peut-être valoir quelque chose pour quelqu''un ?>'),
(96339,'Attendez, attendez, vous avez dit que vous vous appeliez $n ?

$n ! Je suis si content de vous rencontrer enfin. Quelqu''un a livré ici un colis à votre nom et m''a assuré que vous finiriez par venir le chercher. J''ai essayé de lui dire qu''on ne fait pas ça par ici, mais avant que je puisse placer un mot, il était déjà parti !

Et vous tombez à pic. Il allait finir avec toutes les autres ordures que je jette à la mer chaque nuit.

Quoi ? On le fait tous. Bah, prenez votre colis et partez !'),
(96340,'Attendez, attendez, vous avez dit que vous vous appeliez $n ?

$n ! Je suis si content de vous rencontrer enfin. Quelqu''un a livré ici un colis à votre nom et m''a assuré que vous finiriez par venir le chercher. J''ai essayé de lui dire qu''on ne fait pas ça par ici, mais avant que je puisse placer un mot, il était déjà parti !

Et vous tombez à pic. Il allait finir avec toutes les autres ordures que je jette à la mer chaque nuit.

Quoi ? On le fait tous. Bah, prenez votre colis et partez !'),
(96341,'Attendez, attendez, vous avez dit que vous vous appeliez $n ?

$n ! Je suis si content de vous rencontrer enfin. Quelqu''un a livré ici un colis à votre nom et m''a assuré que vous finiriez par venir le chercher. J''ai essayé de lui dire qu''on ne fait pas ça par ici, mais avant que je puisse placer un mot, il était déjà parti !

Et vous tombez à pic. Il allait finir avec toutes les autres ordures que je jette à la mer chaque nuit.

Quoi ? On le fait tous. Bah, prenez votre colis et partez !'),
(96342,'Attendez, attendez, vous avez dit que vous vous appeliez $n ?

$n ! Je suis si content de vous rencontrer enfin. Quelqu''un a livré ici un colis à votre nom et m''a assuré que vous finiriez par venir le chercher. J''ai essayé de lui dire qu''on ne fait pas ça par ici, mais avant que je puisse placer un mot, il était déjà parti !

Et vous tombez à pic. Il allait finir avec toutes les autres ordures que je jette à la mer chaque nuit.

Quoi ? On le fait tous. Bah, prenez votre colis et partez !'),
(96369,'Alors Wrynn est mort...

Je pleurerai les guerriers morts ici, mais leur mort n''aura pas été vaine. Nous en savons plus qu''avant, et ce genre de savoir a de la valeur. Hurlevent, que dis-je, l''Alliance tout entière n''a jamais été aussi vulnérable, et ce savoir est une force.

Merci pour tes services envers la Horde. Pour ma part, je te dois aussi la vie. C''est une dette que je ne suis pas près d''oublier. Je vais sortir d''ici et m''occuper moi-même du sergent Ulka.'),
(96381,'Bien joué, $n. Merci.'),
(96390,'Ces Sombrefer sont peut-être nos cousins, mais c''est pas de la famille, ça c''est sûr. Je ne verse aucune larme pour les malheurs qui frappent ceux qui s''éloignent trop de leur maudite montagne.$B$BEspérons que ça suffira à les dissuader de nouvelles incursions sur ces terres.'),
(96391,'À en juger par cette carte, on dirait bien que ces Sombrefer préparent une sorte d''incursion dans les chambres fortes sous Forgefer. La bande que t''as démantelée à l''est doit être une force d''éclaireurs.$B$BMerci de m''avoir apporté ça. Si on se dépêche, on pourra peut-être les devancer, quel que soit leur but là-dessous.'),
(96392,'Tu vois maintenant, $c ? Ils grouillent comme des cafards, et c''est seulement ceux qu''on voit du ciel.$B$BT''as l''air d''être du genre solide. Que dirais-tu d''un peu de violence ?'),
(96393,'Une incursion des Sombrefer, juste sous nos pieds ? Eh bien, je suis soulagé d''apprendre que le commandant sombrefer a été éliminé.$B$BLes gardes vont descendre nettoyer le reste de la racaille. Nous veillerons à ce que les brèches soient scellées et les niveaux inférieurs renforcés pour empêcher toute nouvelle incursion.$B$BMerci pour tes services envers Forgefer, $c. Prends ceci en modeste gage de ma gratitude. Oh, et si tu revois ce vieux caillouteux de Farsen, des Marteaux-hardis, dis-lui de venir me rendre une vraie visite.'),
(96394,'Ah, bien, c''est réglé alors. Je ne peux pas laisser les autres gardiens refuser d''entrer dans la salle pour faire leur travail à cause de « fantômes » et de « morts en colère », pas vrai ?'),
(96395,'Mon... thane... il... repose... oui... repos.

Merci...

Je... repose...'),
(96403,'Regardez-vous, aussi courageux$g:e; qu''entreprenant$g:e; ! Je suis un gnome de parole, et votre récompense est bien méritée !

Maintenant, laissez-moi jeter un œil au butin... euh, je veux dire... aux objets de famille récupérés. Je dois commencer à les estimer... pardon, à les « cataloguer », pour qu''ils retrouvent leur place au plus vite.'),
(96408,'Salutations, $gl''ami:l''amie;. Comment ça va ?'),
(96435,'<Il y a quelque chose de profondément troublant dans ce tas d''os. La prudence serait peut-être sage ?>'),
(96438,'<Un marteau de guerre brisé gît devant vous, entouré de cadavres de la Croisade écarlate et de la Lame ardente.>'),
(96602,'Merci pour vos services envers le Kirin Tor. Vos contributions sont les bienvenues.'),
(96603,'Merci pour vos services envers le Kirin Tor. Continuez à m''apporter tous les autres fragments de magie que vous trouverez au cours de vos voyages.

Vos services envers le Kirin Tor ne passeront pas inaperçus.'),
(96606,'Maintenant que nous avons appris les bases, pourquoi n''iriez-vous pas apprendre un métier auprès des maîtres du village voisin ? Ils vous apprendront aussi à fabriquer un aménagement de camp adapté à votre nouvelle profession.'),
(96608,'Maintenant que nous avons appris les bases, pourquoi n''iriez-vous pas apprendre un métier auprès des maîtres du village voisin ? Ils vous apprendront aussi à fabriquer un aménagement de camp adapté à votre nouvelle profession.'),
(96609,'J''espère que vous n''avez pas dû tuer trop de mes congénères égarés pour les récupérer.

Je sais que c''était un sacré trajet et j''apprécie l''effort. Comme promis, voici votre récompense.'),
(96616,'Ah, merci, <Class>. Nous en avions cruellement besoin. Même si cela ne purgera pas l''infection, cela soulagera la souffrance pendant qu''elle suit son cours.

Malheureusement, je ne peux plus faire grand-chose d''autre pour mes compagnons, à ce stade, que leur offrir ma sagesse et apaiser leur douleur.'),
(96628,'Vous dites que ça vient des montagnards ? Oui, ça me sera utile. Merci, $c.$B$BDites donc, vous avez vous-même l''air d''$gun aventurier:une aventurière;. Ça vous dirait d''apprendre à camper ?'),
(96629,'Avec ceci, vous pourrez installer un camp n''importe où en pleine nature. Vous n''avez appris que les bases, vous ne pourrez donc pas placer beaucoup d''aménagements autour.

Améliorez votre compétence en cuisine, et vous pourrez peut-être apprendre à faire des feux encore plus grands.

Vous pouvez aussi apprendre les bases de l''aménagement de vos campements auprès d''autres maîtres de métier, si vous maîtrisez leurs savoir-faire.'),
(96630,'C''est mon journal ? Il me manquait depuis un moment. Merci, $C.$B$BDites donc, vous avez vous-même l''air d''$gun aventurier:une aventurière;. Ça vous dirait d''apprendre à camper ?'),
(96634,'Avec ceci, vous pourrez installer un camp n''importe où en pleine nature. Vous n''avez appris que les bases, vous ne pourrez donc pas placer beaucoup d''aménagements autour.$B$BAméliorez votre compétence en cuisine, et vous pourrez peut-être apprendre à faire des feux encore plus grands.$B$BVous pouvez aussi apprendre les bases de l''aménagement de vos campements auprès d''autres maîtres de métier, si vous maîtrisez leurs savoir-faire.'),
(96652,'C''est mon journal ? Il me manquait depuis un moment. Merci, $C.$B$BDites donc, vous avez vous-même l''air d''$gun aventurier:une aventurière;. Ça vous dirait d''apprendre à camper ?'),
(96655,'Avec ceci, vous pourrez installer un camp n''importe où en pleine nature. Vous n''avez appris que les bases, vous ne pourrez donc pas placer beaucoup d''aménagements autour.$B$BAméliorez votre compétence en cuisine, et vous pourrez peut-être apprendre à faire des feux encore plus grands.$B$BVous pouvez aussi apprendre les bases de l''aménagement de vos campements auprès d''autres maîtres de métier, si vous maîtrisez leurs savoir-faire.'),
(96661,'Avec ceci, vous pourrez installer un camp n''importe où en pleine nature. Vous n''avez appris que les bases, vous ne pourrez donc pas placer beaucoup d''aménagements autour.$B$BAméliorez votre compétence en cuisine, et vous pourrez peut-être apprendre à faire des feux encore plus grands.$B$BVous pouvez aussi apprendre les bases de l''aménagement de vos campements auprès d''autres maîtres de métier, si vous maîtrisez leurs savoir-faire.'),
(96666,'Plus vous œuvrerez à nos côtés, plus volontiers nous vous confierons de tâches.'),
(96770,'Merci pour vos services envers le Kirin Tor, $n. Voici votre récompense.$B$B<Après vous avoir remis votre récompense, l''archimage Lan''dalock brandit la tête tranchée du troll et se met à lui parler.>$B$BToi et moi allons avoir une longue conversation, Zum''rah. J''ai bien peur qu''elle ne te plaise pas.'),
(96771,'Merci, $c. Vous m''avez rendu un grand service et avez débarrassé le monde d''un chien de traître.'),
(96772,'Le mage que nous avions repéré était donc en réalité un dragon noir déguisé ? Je ne peux pas dire que je sois très surpris. Les dragons sont toujours rusés.

Le fait que vous vous teniez devant moi suggère que vous avez dû éliminer le dragon, n''est-ce pas ? Vous n''entendrez aucune plainte de ma part. Vous avez récupéré le journal et il y a un scélérat de moins dans le monde. Voilà une bonne journée de travail, à mon avis.

Merci, $n.'),
(96773,'Vous avez bien travaillé. Comme promis, voici votre récompense.'),
(96774,'Bien joué, $n. Merci.'),
(96775,'Bien joué, $n. Merci.'),
(96779,'Avec la mort de Tomas, le donjon de Fort-de-Durn sera sans aucun doute déstabilisé. Les petits voyous du genre du Syndicat sombrent souvent dans le désordre sans figure de proue pour les mener.$B$BBeau travail, $n. Je pourrais faire appel à vous pour de futures missions.'),
(96781,'Il semble que vous ayez les doigts agiles, $n. Très bien.'),
(96782,'Excellent. Je vais les garder en lieu sûr pour l''instant, le temps de décider ce qu''il vaut mieux en faire.

Vous pouvez disposer, $n. Beau travail.'),
(96783,'<Prenant l''uniforme, vous vous préparez pour la suite de votre mission.>'),
(96784,'<Les yeux d''Anastasia se plissent de méfiance.>$B$B... comment êtes-vous au courant de l''accord, au juste ?'),
(96786,'Tiens, tiens, il semble que vous ayez obtenu ceci au prix de grands efforts. Vous jouez bien le jeu du subterfuge.

Si vous vous interrogez sur le contenu de ce colis, j''espère que vous comprenez qu''il est confidentiel.

Quoi qu''il en soit, vous avez servi le manoir avec honneur. Pour cela, vous méritez assurément une récompense.'),
(96796,'J''ai failli ne pas vous remarquer, j''étais en plein... Hé ! Vous en avez trouvé un ! Je croyais que tous les roulements en mithril enchantés avaient déjà été volés. C''est pour ça que vous êtes là, non ?'),
(96797,'Danneth ? Je suis désolé de vous l''apprendre, mais il a disparu depuis des jours.

Son escouade est tombée dans une embuscade près de l''Échine du serpent. On n''a jamais retrouvé de corps, mais j''ai bien peur qu''il y ait peu de chances qu''il soit encore en vie.'),
(96798,'M-merci, $c. Je ne crois pas que j''aurais tenu longtemps seul ici.

Je suis encore trop faible pour me battre, mais si vous vous chargez du gros du travail, on pourrait peut-être percer à travers ces ordures et regagner le donjon.'),
(96799,'J''ai... un neveu, et c''est pour ça que vous êtes venu$g:e; me chercher ?$B$BJ''ignorais que mon frère Denric avait eu un enfant. Ça fait beaucoup à digérer...'),
(96800,'Oh, vous avez dû tuer Doan pour récupérer le livre ? Oh non...$B$B... enfin bref, tout est bien qui finit bien ! Merci d''avoir remis ceci à sa place et de m''aider à terminer ma thèse. Je suis convaincu que faire revivre l''art perdu de la magie runique naine est tout à fait à notre portée, et j''ai l''intention de le prouver !$B$BSi seulement je pouvais entrer à Grim Batol et examiner moi-même les anciennes gravures runiques...$B$BUn jour, peut-être.'),
(96811,'Savoir que Danneth a survécu est un soulagement. C''est un dur à cuire.'),
(96812,'C''est encourageant d''apprendre que le sergent Danneth est prêt à accueillir le garçon. Nous faisons de notre mieux pour nos orphelins, mais rien ne vaut une vraie famille.$B$BMerci d''avoir sauvé le sergent et aidé à réunir une famille. Je vous en prie, prenez ceci en récompense de vos efforts. Ce n''est pas grand-chose, mais c''est bien le moins que je puisse faire.'),
(96821,'Les péons ont peur d''aller vers le sud depuis un moment, $n. Maintenant que vous avez un peu dégagé le chemin, nous pouvons les remettre au travail.'),
(96822,'On se souviendra toujours de ces guerriers, $n. Vous y avez veillé.'),
(96825,'Je vais m''en servir pour préparer quelque chose de bon, et garder les graines pour les planter. Un jour, des figues de Barbarie pousseront tout autour d''Orgrimmar !'),
(96830,'Si ta seule vue ne suffisait pas, tes paroles le confirment : des voyageurs sont revenus à Hyjal !

Ce guerrier que tu as rencontré, qui accorde la miséricorde de la montagne, a raison : j''ai partagé des visions lors d''appels et de canalisations ancestrales.

Ces terreurs volantes ont été empoisonnées, et sont pires à affronter que les ailes démoniaques qu''elles ont remplacées. Nous resterons sur nos gardes face au ciel.'),
(96833,'Je savais que les chimères devenaient plus féroces à chaque changement de saison par ici, mais essayer d''emporter un humain adulte, c''est le plus audacieux qu''elles aient fait jusqu''ici. Le pauvre bougre a de la chance que l''orc dont tu parles ait été là pour l''épargner.

Tu dis que le venin était terriblement corrosif, en plus ? Si la chimère se nourrit des bêtes de la montagne souillées par la gangrène, cela expliquerait que la morsure de sa gueule soit si immonde.'),
(96873,'Beau travail. Dommage pour les trolls tués, mais une fois les sorts d''entrave levés, leurs esprits peuvent reposer en paix.'),
(96875,'Ton travail aide Orgrimmar à grandir. Garde-le à l''esprit quand tu parcours les chemins de la ville.'),
(96876,'Mon sac ! Quand je l''ai lâché pour fuir cette énorme araignée, j''ai cru que je ne le reverrais jamais. Vous êtes $gun vrai héros:une vraie héroïne; !'),
(96877,'Quel trophée, $C ! Ça a dû être tout un combat !'),
(96896,'Je compte rester ici un moment pour parler avec d''autres amis, mais je retournerai bientôt à la chapelle de l''Espoir de Lumière, dans les Maleterres de l''Est. Si jamais vous passez par là, venez me dire bonjour. Nous avons toujours besoin de l''aide d''aventuriers en bonne santé.'),
(96912,'Bon, bon... ça ira ! Souviens-toi, ce voyage ne fait que commencer. Reviens me voir bientôt et je te donnerai un autre défi.'),
(96914,'Ouais, d''accord, je plaisantais. Je reconnais $gun tueur:une tueuse; de sang-froid quand j''en vois $gun:une;. Reviens me voir bientôt et j''aurai une autre épreuve pour toi.'),
(96916,'Bon, l''ami, ne prends pas trop la grosse tête. Jusqu''ici, t''as vu que les trucs faciles. Le prochain défi que j''ai pour toi va t''envoyer ailleurs, alors repose-toi !'),
(96930,'Re-bonjour, marche-terre ! Tu es toujours en vie, à ce qu''il semble. Et il semble aussi que tu aies parlé à cette vieille-pierre de la grotte, Ketharas.

Alors, qu''as-tu appris depuis notre dernière conversation, hmm ?

<Le corbeau écoute attentivement pendant que vous expliquez le périple sur lequel Ketharas vous a envoyé$g:e; jusqu''ici.>

Un mortel... a fait ça ? Oui, oui, oui. Tu auras besoin de l''aide des autres dieux de Hyjal, en effet. Heureusement pour toi, je crois connaître justement l''oiseau bienveillant qui saura lancer ton envol !'),
(96931,'Ah, marche-te... je veux dire, mortel ! Qu''est-ce qui t''amène dans mon domaine ?

<Jereman vous écoute raconter votre aventure sur Hyjal avec une expression qui semble amusée.>

Je vois que tu as rencontré l''oiseau le plus brillant et le plus malin de ma volée. Elle est, bien sûr, aimée de tous. Juste après moi, naturellement.

Elle a eu raison de t''envoyer à moi. Alors, cette vieille-pierre a besoin de puiser dans la puissance des dieux sauvages ? Très bien, alors.'),
(96939,'Qu''avons-nous là ? $gUn:Une; $r qui parle ? Eh bien, voilà qui est... nouveau. Je n''ai pas l''habitude que ma nourriture me parle de son plein gré. Curieux. Je me demande bien ce qui a pu te pousser à venir me voir. Tu te rends compte que je mange des cadavres.

<Marrosis vous toise par-dessus son bec avec une expression maussade, presque lasse.>

Oh. C''est ELLE qui t''a envoyé$g:e; ici, n''est-ce pas ? J''espère qu''elle ne t''a pas accompagné$g:e;.

<Il lève les yeux au ciel avec ce qui se rapproche le plus d''une grimace pour un oiseau.>

La dernière chose dont j''ai besoin, c''est que cette vieille corneille fourre encore ses serres dans mes affaires.'),
(96957,'<Marrosis semble satisfait en examinant les os que vous lui avez apportés.>

J''apprécie la variété que tu m''as apportée, et je suis sûr que ma volée l''appréciera aussi.

Je te remercie de ton aide. D''ordinaire, les mortels craignent la mort, mais la vie et la mort sont les deux côtés d''une même plume. J''ai rencontré peu de mortels prêts à aider comme tu l''as fait. Tu es $gle bienvenu:la bienvenue; sur mes terres, et je n''oublierai pas ce que tu as fait pour Hyjal.

S''il le faut, tu peux aller faire ton rapport à cette vieille corneille poussiéreuse. Je suis sûr qu''elle voudra les ragots.'),
(96964,'Tiens, tiens, tiens. Comme c''est inattendu ! Un mortel ici, sur Hyjal, prêt à risquer sa vie et ses membres pour venir me rendre visite dans ma demeure. Qu''est-ce qui t''amène sur mes terres, hmm ?

<L''expression malicieuse de Renalard s''accentue et il découvre les dents en ce qui semble être un large sourire.>

Ah, c''est donc Jereman qui t''envoie ! Eh bien, pourquoi ne pas l''avoir dit plus tôt ? Ma foi, ça fait un moment qu''elle n''est pas venue battre des ailes par ici. Naturellement, j''ai les réponses à cette petite énigme qu''elle m''envoie.'),
(96971,'Ha HA ! Je t''ai regardé$g:e; d''ici. Ah, berner un démon. Ce n''est pas difficile, mais c''est toujours divertissant !

Maintenant que j''ai tout un tas de ces provisions... eh bien, tu n''as pas à t''en soucier. Je te garantis qu''elles seront bien utilisées. Tu me remercieras plus tard !'),
(96978,'Reculez, porteur de feu et de métal ! Vous êtes peut-être habitué à ce que les miens soient vos proies, mais c''est fini !

Jereman n''est pas le seul dieu de cette montagne. Prenez garde, mortel, de ne pas croiser une puissance plus grande que la vôtre. Vous vous mêlez des affaires des dieux à vos risques et périls !'),
(96979,'Le chemin est dégagé si je reste sur la route ? Les harpies sont exactement le genre d''ennemis que j''essaie d''éviter.

Merci, et merci d''avoir rempli la gourde. J''espère que vous avez pris le temps de vous rafraîchir aux chutes pendant que vous y étiez.

Lorsque j''accomplirai mes rituels de bénédiction, j''utiliserai cette eau pour honorer le passé de la montagne et ses esprits gardiens.'),
(96983,'La chute de l''un de leurs commandants a ébranlé le courage de la Légion. Le chaos permettra à ma lame de fendre leurs rangs.$B$BVous avez combattu à mes côtés à un moment décisif, et votre détermination n''a pas faibli. Pour cela, vous avez mon estime. Que les esprits de la montagne vous jugent digne de ce que vous portez.$B$BTransmettre des armes fait partie de notre rite. Celle-ci est à vous désormais. Chérissez le peu de vie qui y demeure.$B$BNos chemins se croiseront peut-être encore, mais ils ne vont pas dans le même sens. Adieu.'),
(96986,'Excellent travail. Cette bête est indigne de marcher parmi les morts. Qu''elle gise sous eux.'),
(96987,'J''aurais pas dû envoyer un sous-fifre chercher des artefacts inestimables. Ça vaut à peine d''être vendu dans un kiosque à touristes ! Quoi, t''as juste pris le premier bouquin qui dépassait des autres ?$B$BLaisse tomber. Je peux peut-être le bomber de peinture dorée et dire qu''il appartenait à un archimage ou un truc du genre.'),
(96988,'Fêlé. Fêlé. FÊLÉ.$B$BJe ne peux rien tirer de tout ça ! J''ai dit de désactiver les sentinelles, pas de les pulvériser ! À quel point elles pouvaient être dangereuses ?$B$BMes rêves d''abominations de magus sont au point mort. Pour l''instant.'),
(96991,'Les sacs de Galvinquam rejoindront le reste du matériel que nous restaurons. Je vois qu''il transportait plus qu''il ne le pensait : il y a là-dedans des outils qui nous serviront pour reconstruire.

Vous avez facilité son voyage et nous avez laissé le temps de préparer un accueil digne de ce nom pour quelqu''un qui a grandi dans les basses plaines. La montagne demande beaucoup à ceux qui la gravissent pour la première fois.

Grâce à vous, son cœur atteindra le sommet avec encore des forces à donner.'),
(96998,'Ça... ça être une bande de combat sombrelance. Tu vois comment elle se plisse comme ça ? Ça veut dire qu''elle était roulée serrée, ouais ? Pour pas que les couleurs déteignent les unes sur les autres.$B$BOn peint à frais avant la bataille, pour garder les esprits éveillés et la force qui coule. Les vieilles coutumes. Des importantes.'),
(96999,'Ça... ça être à lui. Mon grand frère, Qujo. Tant de saisons passées, et le tissu porte encore sa marque. Les esprits être bons d''avoir laissé quelque chose.

Mon frère, il marchait sur les vieux chemins avec fierté. Il chassait pour que les autres puissent dormir.

Tu le ramènes à la maison en rapportant ça. Ça compte. Plus que l''or, plus que les mots.

Sen''jin va honorer vos deux noms autour du feu ce soir.'),
(97000,'En ouvrant la vieille armoire poussiéreuse, il est clair que ni bête ni main ne l''a dérangée depuis sa dernière utilisation.$B$BParmi les vêtements de cérémonie, les tabliers de travail et le linge, des papiers et des croquis jonchent le fond du meuble.$B$BVous soulevez un livre pour l''examiner de plus près et vous rendez compte qu''il s''agit d''un registre des biens appartenant à la famille Sawyer.'),
(97001,'C''est plus que je n''espérais. Oui, nous gagnions notre vie en vendant des arcs, des flèches et des chariots. Toujours demandés, et avec du bois sec, nous pouvions retourner un chariot et le remplir entièrement de nos marchandises en une seule journée.$B$BMerci. Ce registre me permettra peut-être de récupérer une partie de nos terres.'),
(97005,'Mes hommes morts reposeront plus sereinement en sachant qu''il y a un de ces monstres de moins dans le monde. Vous avez bien agi, et vous êtes $gun défenseur:une défenseure; loyal$g:e; et vaillant$g:e; de l''Alliance. Merci.$B$BAllez avec honneur, $n.'),
(97009,'Une offrande digne.

Des excroissances cruelles (cornes, épines, armure) qui volent en éclats acérés. Même en ruine, elles ont soif de blesser.

Je vais lier ces pointes et les renforcer de mon propre feu runique. Que la Légion sente sa propre force retournée contre elle. Qu''elle sente la peur qu''elle a semée dans le cœur des races mortelles.

Leur douleur est ma raison d''être.'),
(97010,'Bien frappé. Attaqués d''en haut, ils ont vite cédé, comme prévu.

Vous l''avez mérité. Elle sera bien employée entre vos mains habiles.

Un jour, je marcherai de nouveau aux côtés d''autres. Quand Hyjal sera débarrassé une bonne fois pour toutes de la menace démoniaque. Il y a toujours un autre front, un autre corrupteur à abattre.

Soyez la peur des démons.'),
(97022,'Content que vous soyez arrivé$g:e;, $n. Vous avez beaucoup vu et beaucoup voyagé, et vous êtes maintenant $gprêt:prête; pour la prochaine étape de votre parcours de paladin.'),
(97047,'<Une vague de soulagement envahit le visage de Wendel.>

Oh, merci ! Merci infiniment, $gl''ami:l''amie; ! Vous m''avez vraiment sauvé la peau.'),
(97048,'Ah, tu dois être $n. Mathers me dit que vous vous êtes évadés ensemble du camp de Kurzen. Il dit que vous avez fait tomber des têtes, tous les deux. Une belle paire de fines lames que vous faites !

<Le capitaine Aransas marque une pause pour jauger votre réaction.>

Ha har ! Je sais que c''est des bobards, matelot. Mathers est un bon gars, mais la seule lame qu''il soit capable de manier, c''est un couteau de cuisine.

N''empêche, je te remercie d''avoir sauvé un membre de mon équipage. Un bon cuistot n''a pas de prix dans ce métier.'),
(97049,'Mmm, comme c''est intéressant ! Cela semble avoir une sorte d''effet régénérant, même sur la peau putréfiée. On dirait que la peau paraît moins flétrie, moins vieillie. Évidemment, cela ne change pas sa nature putréfiée, mais c''est tout de même remarquable.

Je dois en informer mes collègues immédiatement !

Ah, oui. Voici vos pièces, maintenant allez-vous-en. J''ai des expériences à mener.

<Le chimiste Fuely fait un geste dédaigneux de la main en retournant à ses expériences.>'),
(97074,'Salutations, $c ! Je suis heureux de voir que vous avez terminé votre formation avec Jartsam. Ça me fait plaisir qu''il vous ait envoyé$g:e; vers moi !'),
(97119,'Elles sont si petites, mais si délicieuses. Merci pour ça. Je veillerai à les partager !

En échange, j''ai quelque chose pour vous : mes notes de cuisine sur la préparation de la viande de cerf, notre repas le plus courant ici, en altitude.'),
(97130,'Merci de l''avoir récupéré. Lan''dalock et moi débattons depuis longtemps de la nature de la magie du sang des Gurubashi. Un artefact comme celui-ci devrait être inestimable pour nous aider à mieux comprendre cette magie primitive.'),
(97170,'Bonjour, <Class> ! Je suis heureux de voir que vous avez terminé votre formation avec Randal. Ça me fait plaisir qu''il vous ait envoyé$g:e; vers moi !'),
(97171,'Excellent, $n ! Je vois que vous avez fait votre choix, et quel beau choix.$B$BJe suis fier de pouvoir vous confier l''un de nos chevaux. Je dois dire que celui que vous avez choisi semble déjà vous apprécier ! J''espère que vous prendrez bien soin de lui, et lui de vous.$B$BRevenez si jamais vous avez besoin de nouveaux fers ! C''est offert par la maison.'),
(97173,'Excellent travail, $n.$B$BMon collègue et moi avons hâte d''étudier et de répertorier la magie qui imprègne ce totem.'),
(97174,'Je suis content de vous voir, $n.

Vous êtes venu$g:e; de loin et avez déjà beaucoup accompli, mais la route qui vous attend sera tout de même difficile. Vous affronterez de nombreuses épreuves, et elles ne sont pas un simple exercice : le compagnon que vous cherchez a besoin d''être libéré d''un grand mal. Tout comme nos liens avec le roi-liche ont jadis été brisés, vous serez la force de la vindicte qui brisera les liens de cette noble bête.'),
(97175,'Ça fera très bien l''affaire. Laisse-moi maintenant m''assurer d''avoir bien préparé cet encensoir pour tes besoins futurs...'),
(97176,'Bien joué, $n. Vous portez un lourd fardeau, mais sachez que vous avez libéré ces âmes de leur tourment sans fin.

Vos prochaines étapes feront de nouveau appel au sacrifice et au jugement. J''ai confiance : vous ferez votre devoir.'),
(97177,'Oui, ça ira. Le sacrifice est toujours un élément essentiel de ce qu''il faut pour être $gun:une; $c, que l''on soit parmi les vivants ou parmi les Réprouvés... mais vous le savez déjà bien.

Maintenant, $n, cet encensoir vous servira de réceptacle pour libérer les esprits torturés qui considéraient jadis Lordaeron comme leur foyer. Les paladins toujours vertueux de la Main d''argent appelleraient cela le jugement. Pour ceux d''entre nous qui ont été forcés d''exister en esclaves sous la poigne glacée de la mort, cela s''appelle la miséricorde.'),
(97178,'<Ott grogne après que vous lui avez présenté votre requête.>

Je commence à devenir populaire auprès de vous autres paladins, allez savoir pourquoi. Oui, je fabriquerai le caparaçon qu''il vous faut, mais le coût des matériaux sera élevé.

Vous, les paladins, me faites encore honneur en venant me chercher pour cette tâche, et vous avez mon respect pour cela. J''espère pouvoir à la fois être à la hauteur de vos attentes et justifier la dépense.'),
(97183,'Je suis fier de vous, $n. À chaque pas que vous faites, vous poussez notre jeune ordre plus loin vers un avenir solide.$B$BPour votre dernier défi, vous utiliserez ce caparaçon pour harnacher votre destrier. Mais avant cela, vous aurez une ultime épreuve à surmonter.$B$BIl reste aussi un dernier objet à fabriquer avant de commencer, $n. Comparé à ce que vous avez déjà accompli, cette dernière partie devrait être facile...'),
(97196,'Cela fera parfaitement l''affaire. Nous avons privé nos ennemis d''un outil important, et nous nous sommes dotés d''une arme puissante contre le Fléau.'),
(97197,'Oh, merci, $n ! J''ai hâte de commencer à étudier cet échantillon !'),
(97198,'Merci pour vos efforts, $n. Je suis sûr qu''il n''a pas été facile de récupérer ce totem, et le Cercle terrestre vous est redevable.'),
(97203,'Ah, bonjour, $c. Je suis ravi de voir que vous avez terminé votre formation avec Velma.

Elle a avec ces créatures un don que peu d''autres possèdent. Si vous vous êtes formé$g:e; avec elle, vous n''aurez aucun problème avec nos montures ici, à Brill.'),
(97220,'Oh, voyons. Vous croyez qu''on va monter ça nous-mêmes par l''escalier ? Garder les objets de valeur intacts relève de votre responsabilité jusqu''au moment où vous les déposez.'),
(97222,'Ouais. Il y a une raison pour que ce gond s''ouvre vers l''intérieur, de leur côté : pour que la porte ne soit pas bloquée par des gens qui laissent leurs affaires n''importe où.$B$BConsidérez que nous sommes en relation d''affaires, $C.$B$BNous respectons votre commerce et attendons que vous respectiez le nôtre.'),
(97223,'Merci, $n. Je suis heureux que nous puissions préserver sa lignée et les élever pour en faire nos alliés. Vous avez rendu un grand service à notre tribu.'),
(97225,'Vous avez accompli un grand exploit pour notre tribu aujourd''hui.$B$BContrairement à certaines tribus, notre lien avec notre loa est fait de vénération et de respect, et nous lui devons beaucoup.$B$BJe ne voudrais pas que les Sombrelances perdent sa faveur.'),
(97234,'Voyons voir. Le club de lecture de Roy, c''est ça ? Je reconnais cette technique d''emballage.$B$BEh bien, s''il dit que c''est de ça que les gens veulent parler, ça me va très bien. Les ouvrages qui nous reviennent sont toujours dans le même état que quand on les a prêtés, alors on sait qu''ils les traitent avec respect, aussi provocants que soient les mots.'),
(97235,'Merveilleux, je vais commencer à les fabriquer immédiatement. Libre à vous de regarder, vous aurez peut-être choisi votre préféré avant même que j''aie terminé.'),
(97236,'Tiens, tiens. Comme j''aime les surprises, $n.$B$BCe spécimen fera assurément progresser mes études.'),
(97237,'Les voilà ! Certains sentent même l''exotisme ! Fantastique, j''ai hâte qu''on ait des conversations animées sur ces écrits.$B$BDans la cave, après la fermeture, bien sûr.$B$BMerci pour la course rapide, $n. Comme promis, c''est offert par la maison. Ici, on tient parole.'),
(97263,'Quoi ! Je vais tous les jours à la boîte aux lettres près de la banque pour chercher ce colis ! Cette ville devrait revoir son plan. Pas facile de s''y retrouver, comme au Nid-de-l''Aigle !$B$BVoyons ce que j''ai là... des outils pour sculpter les totems... une hache de rechange... une espèce d''appareil gobelin ? J''ai pas commandé ça ! Ah, je vais juste le renvoyer.$B$BEuh, enfin... je veux dire... merci de m''avoir apporté tout ça. Voici un petit quelque chose pour ta peine.'),
(97270,'T''as gagné !$B$BMais une seule victoire suffit pas pour devenir grand maître de l''Arène !$B$BFaudra que tu battes TOUS les monstres qui vivent dans l''Arène.'),
(97275,'Grorru... quoi ?$B$BVous dites que Yelmak a fait cette potion avec de l''herbe-lance et de la massette, sans aucun autre composant ? J''ignorais que les chimistes avaient vraiment besoin de ces plantes ordinaires qu''on voit tous les jours.$B$BIl a peut-être raison. Je passe peut-être à côté de beaucoup de choses en me jetant d''abord sur la flore la plus rare et la moins étudiée.$B$BDrakath, choisissez l''une de ces potions que j''ai préparées tout à l''heure. Merci d''avoir pris le temps de passer à notre boutique.'),
(97277,'Oui, ça m''étonne pas d''apprendre que ce léopard des neiges se régalait du sanglier qu''on s''apprêtait à faire rôtir !

Goz aura un souci de moins maintenant que t''as rapporté son journal de bord. Il pourra peut-être enfin consacrer toute son énergie à se remettre sur pied.

Merci, $n. Prends un petit quelque chose en gage de ma gratitude, pour avoir fait le trajet et pour avoir protégé les collines.'),
(97279,'Merci d''avoir rapporté ces armes, $n. Je vais me mettre à les réparer pour la prochaine vague de recrues.'),
(97281,'Ouah, où est-ce que t''as trouvé un truc aussi chouette ? Tu sais, ça me rappelle l''autre truc que mon patron Gazlowe me disait toujours...'),
(97282,'Hé, merci, l''ami ! Tu m''as vraiment beaucoup aidé, et je t''en suis reconnaissant.$B$BEspérons que j''arriverai à recharger tout ça avec ces organes. Je parie que ça fera réfléchir à deux fois ces maudites harpies avant d''attaquer de nouveau ma caravane. J''espère vraiment que ça va marcher.$B$BDe toute façon, t''as rempli ta part du marché. Prends ça pour ta peine.'),
(97286,'Vos actes montrent que vous respectez le savoir. La bibliothèque vous est ouverte pour vos études.'),
(97288,'Oho ! Je crois que je connais cette tête. Une plaisanterie cruelle de notre Dame noire. Une plaisanterie délicieuse, d''ailleurs.$B$BJe crois que j''ai un usage pour ça.'),
(97289,'<Le corps reprend vie dans un sursaut, paniqué, revivant ses derniers instants.>$B$BVous...'),
(97290,'Il ne coopère pas, hein ? Excellent. J''adore les défis.'),
(97292,'Excellent. Laissons sa chair mijoter un moment. Laissons-lui le temps de s''habituer à son nouveau foyer.$B$BJe n''ai plus besoin de ce misérable pour l''instant, mais nous garderons un œil sur lui. J''ai de grands projets pour l''avenir d''Othmar.'),
(97319,'Avec le recul, venir ici était sans doute une mauvaise idée.'),
(97327,'Vous vous êtes montré:e; un allié loyal en temps de conflit. Même s''il y aura des larmes, les habitants d''Ursolan seront reconnaissants pour ces souvenirs.'),
(97328,'Tu dis que tout ça est tombé d''un zeppelin écrasé au nord de la jungle, et que les trolls Scalp-rouge avaient mis la main dessus ? C''était censé arriver au port de Mèche-poudre il y a SIX SEMAINES ! On avait même passé un accord avec Grom''gol pour utiliser leur tour de zeppelin pour une expédition express !

Je me demandais pourquoi Whizzbuzz m''envoyait des lettres sarcastiques. On n''aurait jamais dû laisser Zimmix prendre les commandes après ce qui s''est passé la dernière fois.

Super. Vraiment super. Prends ça et va-t''en, j''ai des déclarations d''assurance à remplir.'),
(97329,'C''est la clé ?

<Zimmix se jette contre l''avant de sa cage et essaie à plusieurs reprises de vous arracher la clé.>

Donne-la-moi !'),
(97331,'Oh, mon or. C''est TOI qui as sauvé Zimmix ?$B$BTu ne pouvais pas tomber plus mal. On venait de porter un toast pour fêter le fait qu''il ne nous casserait plus les pieds, et on a une autre livraison cruciale qui arrive et qui n''a encore été confiée à personne. Bien sûr, il essaie déjà de se l''approprier et, bien sûr, je dois m''y opposer, sinon on risque une autre de ses grosses bourdes !$B$BUn conseil : si tu vois un gobelin enfermé dans une cage, il l''a sans doute mérité. La prochaine fois, laisse-le là.'),
(97332,'Hein ? Qu''est-ce que t''as pour moi ?

<Whizzbuzz jette un œil dans la caisse et son visage s''illumine aussitôt de surprise.>

Regarde-moi ça ! Lozgil a fini par s''exécuter. Il a juste fallu une lettre cinglante et payer le coursier pour qu''il le menace, histoire de faire passer le message. Je me demande quelle sera son excuse. Le capitaine du navire s''est fait capturer ? Un zeppelin s''est écrasé ?

Haha, tu imagines ? On n''a même pas de tour de zeppelin par ici !

T''as l''air d''en avoir bavé pour livrer ça, alors voilà une récompense.'),
(97386,'Bien joué, $n. Merci.'),
(97405,'C''est fait ? Pfiou, j''espère bien. Je crois que Gnaz ne se rend pas compte que si on énerve assez les ogres, ils vont monter jusqu''ici et mettre en pièces son petit bolide de course !

Merci, je peux enfin pousser un soupir de soulagement.

<Et Knaz pousse effectivement un soupir de soulagement.>'),
(97413,'Cette malédiction s''est abattue sur nous pour un simple médaillon. Le seigneur Valthalak sait vraiment garder rancune.$B$BNous nous efforcerons de trouver les morceaux restants, avant que je connaisse une fin prématurée, j''espère. Mais d''abord, voyons votre récompense.'),
(97453,'Ah, j''aurais dû me douter que le petit Gemmy essaierait de convaincre quelqu''un de l''aider.

Malheureusement, il l''a échappé belle la dernière fois qu''il est sorti, et je ne sais même pas ce qui peut encore rôder là-dehors.

Non, il ne mettra plus un pied au-delà de ces portes avant une dizaine d''années. En fait, dès que son père sera revenu de Baie-du-Butin, il repartira directement à Durotar.

Tu n''as pas à lui annoncer la nouvelle, je m''en charge.'),
(97490,'T''as eu Grêlerance ! Bon, voyons voir cette... mousse.

Ce truc est pas mal du tout, maintenant que je l''ai sous le nez. C''est plus froid qu''une poignée de neige, mais ça fond pas !

Faut que j''essaie ça...

Merci, mon pote.'),
(97530,'Bien joué, $n. Merci.'),
(97534,'Belle récolte, pied-de-sable. Je vais les passer au concasseur et à la trieuse pour les sortir de nos étagères en vitesse !

Tiens, prends un peu d''argent, va te payer un verre.'),
(97536,'Comment vont tes mains ? Tu sens encore tes doigts ?

T''en fais pas, ça devrait vite passer. Maintenant, on peut les observer à distance raisonnable !

Merci, $n.'),
(97538,'Ah, merci, $n.$B$BCela compte beaucoup pour moi que vous soyez allé:e; jusque là-bas pour ce qui doit sembler une lubie bien futile de vieux tauren, mais grâce à votre gentillesse, j''aurai assez de pigment pour le reste de la saison.$B$BMerci de soutenir mon gagne-pain. Je m''efforcerai de créer quelque chose de magnifique avec les pigments que vous m''avez apportés.'),
(97539,'Splendide fil d''araignée. Quand on vous recoud, une petite infection est le... cadet de vos soucis.$B$BHum, excusez-moi encore une fois. Humour de médecin.$B$BMerci d''aider l''infirmerie, $n. Si seulement on pouvait recevoir ce genre d''aide plus souvent.'),
(97540,'Continuons jusqu''à Torta.'),
(97583,'<Le limon frémit d''une énergie nouvelle. Il semble vouloir vous suivre, maintenant qu''il vous associe à de la nourriture.>'),
(97617,'Fantastique ! C''est largement assez pour plaider en faveur du retour d''équipes dans les Terres ingrates. Je sais que tout le monde a les yeux rivés sur Uldaman, mais on ne peut pas laisser ça nous détourner de toutes les découvertes qui nous attendent forcément partout dans les plaines.

J''imagine que vous avez fait fuir ceux, ou ce, qui avaient pris ces lieux, hein ? Je l''espère bien, sinon le patron va me passer un savon pour avoir menti sur leur sécurité...'),
(97663,'Mes provisions ! Et avez-vous réussi à...

<Mus''hale trouve le parchemin griffonné dès qu''il ouvre le sac de provisions.>

Votre aide est très appréciée, $n. Avec mes affaires et de quoi étudier, j''ai largement de quoi passer le temps pendant ma convalescence. Et je peux me permettre de dormir dans la hutte cette nuit.

Adieu, $gmon ami:mon amie;.'),
(97821,'<Dorgaron fait un bond de côté quand vous surgissez apparemment de nulle part pour tendre l''artefact à l''archéologue.>$B$BOuah ! D''où vous sortez, vous ?$B$B<Son attention se porte aussitôt sur l''artefact et il change de position pour l''examiner sous différents angles.>$B$BOù dans les Terres ingrates avez-vous trouvé ça ? Quelle incroyable trouvaille, que je vais consigner dans les registres sur-le-champ. Pourquoi ne l''emporteriez-vous pas dans vos aventures ? Un jour, vous pourrez l''ajouter à un musée.'),
(97884,'Merci, $c. Je doute fort que j''aurais survécu au voyage ou à la destination, vu l''état dans lequel vous dites que se trouve Clairbois.

Ce tome est exactement ce qu''il me fallait. Je suis heureux de dire que toutes les pages y sont, en plus.

Peut-être pourrai-je apprendre un nouveau métier dans la non-vie. Cela me donnerait au moins un savoir-faire à perfectionner pour le reste de ma non-existence.'),
(97891,'Ah, merveilleux ! J''attendais l''arrivée de la potion d''Alessandro. Les six dernières qu''il m''a envoyées se sont déstabilisées en route, mais vous arrivez juste à temps !

Tenez, prenez ceci pour votre peine. Ce sera tout pour l''instant, à moins que vous n''ayez d''autres affaires avec moi ?

Sinon, retirez-vous, que je puisse poursuivre mes expériences sans être dérangé.'),
(97894,'C''est le vieux Borgy qui vous envoie ? Il veille toujours sur moi.$B$BUne paire de bras en plus nous serait bien utile ici. Les affaires sont quasiment à l''arrêt depuis la récente tragédie, et je crois que vous pourriez aider à remettre les choses en ordre.'),
(97899,'Et voilà, les instructions pour votre propre puits de mana. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BUn camp n''est pas complet sans feu de camp. Il vous en faudra un comme base de votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Allez voir quelqu''un qui pourra vous former à la cuisine si vous n''en avez pas encore appris les bases.'),
(97900,'Et voilà, vous pouvez désormais fabriquer votre propre meule à aiguiser. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97901,'Et voilà, vous pouvez fabriquer votre propre luth enchanté. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BUn camp n''est pas complet sans feu de camp. Il vous en faudra un comme base de votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Allez voir quelqu''un qui pourra vous former à la cuisine si vous n''en avez pas encore appris les bases.'),
(97902,'Et voilà, vous pouvez désormais fabriquer votre propre robot à composants. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97903,'Et voilà, vous pouvez désormais fabriquer votre propre trousse de premiers soins. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97904,'Et voilà, tu peux fabriquer ton propre bocal à poissons. La plupart des gens, y aiment pas trop qu''on installe des camps au centre de la ville, alors faudra aller en pleine nature si tu veux l''essayer.$B$BUn camp, il est pas complet sans feu de camp, man. Il t''en faudra un avant d''installer ton camp. La plupart des cuisiniers, y peuvent t''apprendre à faire un feu. Va voir quelqu''un qui peut te former aux arts culinaires si t''en as pas encore appris les bases.'),
(97905,'Et voilà, tu peux fabriquer ta propre bougie d''encens. La plupart des gens, y aiment pas trop qu''on installe des camps au centre de la ville, alors faudra aller en pleine nature si tu veux l''essayer.$B$BUn camp, il est pas complet sans feu de camp, man. Il t''en faudra un avant d''installer ton camp. La plupart des cuisiniers, y peuvent t''apprendre à faire un feu. Va voir quelqu''un qui peut te former aux arts culinaires si t''en as pas encore appris les bases.'),
(97906,'Et voilà, votre propre tente de camp. La plupart des gens n''aiment pas trop qu''on monte des tentes au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97907,'Et voilà, vous pouvez désormais fabriquer votre propre magnétite. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97908,'Et voilà, vous pouvez désormais fabriquer votre propre chaise de camp. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97914,'<Baros ouvre la lettre et commence à la lire, son sourire s''effaçant.>'),
(97919,'Et voilà, vous pouvez désormais fabriquer votre propre trousse de premiers soins. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97920,'Et voilà, vous pouvez désormais fabriquer votre propre bocal à poissons. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97922,'Et voilà, votre propre tente de camp. La plupart des gens n''aiment pas trop qu''on monte des tentes au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97924,'Et voilà, vous pouvez désormais fabriquer votre propre chaise de camp. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97926,'Triste nouvelle, en effet. Je vous remercie tout de même d''avoir fait le voyage.$B$BHurlevent comme Darnassus refusant de nous venir en aide, il semble que le sort d''Auberdine ne dépende que de nous.'),
(97927,'Et voilà, vous pouvez désormais fabriquer votre propre puits de mana. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97928,'Et voilà, vous pouvez désormais fabriquer votre propre meule à aiguiser. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97929,'Et voilà, vous pouvez désormais fabriquer votre propre luth enchanté. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97931,'Et voilà, vous pouvez désormais fabriquer votre propre trousse de premiers soins. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97933,'Et voilà, vous pouvez désormais fabriquer votre propre bougie d''encens. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97934,'Et voilà, votre propre tente de camp. La plupart des gens n''aiment pas trop qu''on monte des tentes au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97935,'Et voilà, vous pouvez désormais fabriquer votre propre magnétite. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97936,'Et voilà, vous pouvez désormais fabriquer votre propre chaise de camp. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97938,'Et voilà, vous pouvez désormais fabriquer votre propre puits de mana. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97939,'Et voilà, vous pouvez désormais fabriquer votre propre meule à aiguiser. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97940,'Et voilà, vous pouvez désormais fabriquer votre propre luth enchanté. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97941,'Et voilà, vous pouvez désormais fabriquer votre propre robot à composants. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97942,'Et voilà, vous pouvez désormais fabriquer votre propre trousse de premiers soins. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97943,'Et voilà, vous pouvez désormais fabriquer votre propre bocal à poissons. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97944,'Et voilà, vous pouvez désormais fabriquer votre propre bougie d''encens. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97946,'Et voilà, votre propre tente de camp. La plupart des gens n''aiment pas trop qu''on monte des tentes au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97948,'Et voilà, vous pouvez désormais fabriquer votre propre magnétite. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97949,'Et voilà, vous pouvez désormais fabriquer votre propre chaise de camp. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97958,'Et voilà, votre propre tente de camp. La plupart des gens n''aiment pas trop qu''on monte des tentes au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97959,'Et voilà, vous pouvez désormais fabriquer votre propre magnétite. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97972,'Et voilà, vous pouvez désormais fabriquer votre propre bannière de ralliement. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.

Oh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(97977,'Oh, c''est encore pire que je ne le pensais.$B$BCes gravures nous apprennent que les Pins-tordus ont commencé à faire des cauchemars où une grande ombre les anéantissait. Bientôt, cette peur s''est muée en rage, et l''ombre a pris les traits de leurs anciens amis elfes. Avoir conscience que son propre esprit vous échappe...$B$BNotre seul espoir est que cela nous aide à mieux comprendre ce qui se passe sur Teldrassil. Merci pour votre aide, $n.'),
(97979,'Vous avez vu ce que notre déesse nous offre. Faites-en bon usage, et elle ne vous abandonnera jamais.'),
(97985,'Excellent ! J''ai du mal à contenir mon excitation. Oh, et le cœur a encore des impulsions électriques ? Impressionnant. Je n''aurai pas besoin de le ranimer par une décharge, alors !$B$BCe cœur sera un merveilleux ajout à l''abomination, et il semble bien avoir la taille prévue, si ces notes sont exactes.$B$BAh, j''adore quand un plan se déroule sans accroc.'),
(98013,'Ne vous tourmentez pas, jeune :amie;. Piller son propre foyer pour un sombre maître...$B$BC''est impardonnable.'),
(98021,'Ça fait des mois que je supplie Hurlevent de m''aider, et il m''envoie un elfe maigrichon ? Bon, faute de grives, on mange des merles, j''imagine.

Bienvenue en Marche de l''Ouest, $c. Voyons si on peut vous mettre au travail.'),
(98025,'C''est bon de savoir que ce problème est réglé, mais cela m''attriste que nous n''ayons pu trouver une autre solution. Jai''vhanel était un peu la gardienne de cette région depuis un bon moment, et je ne sais pas ce qui a pu la faire sombrer dans la folie.$B$BQuoi qu''il en soit, merci pour vos services aujourd''hui, $C. Les routes d''Auberdine sont de nouveau sûres.'),
(98027,'Bien joué, $n. Merci.'),
(98028,'<Onu semble surpris, ou aussi surpris qu''un ancien peut le paraître.>$B$BDes escaliers qui descendent à Mathystra ? Se pourrait-il que...$B$B<Onu secoue la tête.>$B$BJe dois en discuter avec les autres. Pour l''instant, sachez que c''est une bonne chose que vous l''ayez découvert avant les nagas... ou leurs alliés cultistes.$B$BJe vous en prie, acceptez ceci en remerciement de vos efforts. Vaincre un gardien élémentaire n''est pas un mince exploit.'),
(98042,'<Thundris reste silencieux un long moment.>$B$BCela porte la marque d''un mal ancien, $C. Je veillerai à ce que ce soit apporté à Darnassus sur-le-champ pour être étudié.$B$BAnde''thoras-ethil.'),
(98046,'Ne faites pas attention à l''archidruide, $n. Il porte un lourd fardeau en l''absence de Malfurion.$B$BAttendez ! Il reste encore quelques gouttes dans la fiole ! C''est peut-être pour ça que son incantation a échoué ?'),
(98059,'Bien joué, $n. Merci.'),
(98065,'Forteramure a beaucoup fait en l''absence de mon bien-aimé, mais il n''est pas Malfurion. Et ce n''est pas lui qui dirige les affaires de Darnassus : ce fardeau est le mien seul.$B$B<Le visage de Tyrande s''apaise.> Je vous prie de m''excuser. Comme vous l''avez sans doute vu, nous avons de nombreux défis à surmonter.$B$BFandral est archidruide pour l''instant, et je vous demande de respecter sa fonction. Mais ses affaires relèvent du druidisme, et les miennes non seulement d''Élune, mais aussi de la conduite de notre peuple selon sa volonté.$B$BChaque goutte de cette eau est bénie par notre déesse. Je vous remercie de l''avoir sauvée.'),
(98067,'Merci pour votre aide. Même si je trouve la paix dans les rituels quotidiens, il est agréable d''avoir un moment pour réfléchir.'),
(98069,'Merci, $n. Ces provisions nous permettront de tenir jusqu''à l''arrivée du prochain chargement.'),
(98070,'Quelle merveilleuse nouvelle ! Je vais faire savoir à nos fournisseurs qu''on s''est occupé des harpies. C''est au moins une menace de moins pour les prochaines caravanes.'),
(98071,'Bien joué, $n. Merci.'),
(98072,'Vous êtes  vrai talent:un vrai talent; naturel ! Dites, si un jour vous décidez de faire une pause dans votre vie d''aventure, revenez voir votre copain James. Je vous mettrai tout de suite au travail !$B$BCela dit, vous serez encore plus $gvieux:vieille; d''ici là, j''imagine. Tant pis !'),
(98093,'Merci de m''avoir aidé, $n. Je dirai au camp Taurajo que vous avez réussi à me secourir. J''ai eu tellement de chance que vous m''aidiez, j''aurais pu rester coincé là toute la journée !$B$BC''est tout ce que je peux vous donner, mais j''espère que ça vous sera utile.$B$BJe m''en irai dès que j''aurai prudemment redescendu.'),
(98094,'Charmant. Un nouveau visage pour le travail sur le terrain.

Bon, voyons ce que vous avez.'),
(98155,'Merci, $n ! Ces peaux sont en parfait état. Je n''imagine pas qu''il ait été facile d''en obtenir autant, mais je vous suis très reconnaissant de votre travail.'),
(98156,'Ça vient de notre sœur ? Nous n''avions pas eu de ses nouvelles depuis un moment. J''espère qu''elle va bien.$B$BMa parole, ces peaux ont une si belle couleur de fourrure ! Kelly et moi veillerons à en faire bon usage.$B$BMerci d''avoir fait ce long voyage. C''est bon de savoir que Kristy va toujours bien et qu''elle pense à nous.'),
(98166,'Excellent, $n ! Je vois que vous avez fait votre choix, et quel beau choix.$B$BJe suis fier de pouvoir vous confier l''un de nos chevaux. Je dois dire que celui que vous avez choisi semble déjà vous apprécier ! J''espère que vous prendrez bien soin de lui, et lui de vous.$B$BRevenez si jamais vous avez besoin de nouveaux fers ! C''est offert par la maison.'),
(98189,'Vous avez réussi à le reprendre à ces monstres ! Il ne reste plus beaucoup d''objets ayant appartenu au défunt roi.'),
(98190,'Vous avez ma gratitude pour l''avoir récupéré. Je suis soulagé qu''il ne soit pas tombé entre de mauvaises mains.'),
(98191,'Par la Lumière... on dirait tout à fait son fils...$B$B<Le seigneur Grayson Brisombre marque une pause.> Cette statuette a bien été bénie. Son lien avec Terenas, le fait qu''elle ait survécu à ce que ce monstre lui a fait... elle recèle un grand pouvoir pour ceux qui croient en sa force.$B$BMieux vaut la garder ici pour l''instant, sous la garde de l''ordre des paladins. Nous méditerons à son sujet pour en apprendre davantage sur ses dons, et peut-être nous aidera-t-elle dans les temps sombres à venir.$B$BMerci, $c. Que la Lumière vous bénisse.'),
(98192,'Ça bon ! Toi avoir bonnes peaux à écailles. Nous pas en manquer bientôt.

Dernière fois nous en manquer, nous pas avoir assez pour couvrir un ogre. Beaucoup de nous pas avoir couverture alors.

Amis orcs pas aimer ça. Eux le dire, très beaucoup, énormément.'),
(98197,'Ah ! Un peu humide, mais rien que quelques jours au soleil ne puissent arranger.$B$BMerci, $C. Ça fait du bien de ne pas dépendre uniquement des cargaisons de Theramore ou d''Auberdine, pour une fois !'),
(98203,'Ça être celui-là. Un spectacle affreux.

Œufs d''araignée, asticots, rien de tout ça on veut dans notre village.

Vas-y, avec la protection des loas. Les Vengebroches te remercient pour la chasse aux nuisibles.'),
(98208,'Elle a survécu ! Oh, loué soit Élune !$B$BMille mercis, $N. Si vous le voulez bien, j''ai encore une faveur à vous demander...'),
(98209,'Le Nord''el a survécu ? C''est impossible... après toutes ces années !$B$BNotre déesse est vraiment merveilleuse !$B$BMerci de l''avoir apporté ici. C''est une lumière rare dans les temps sombres que nous traversons, et le symbole non seulement de la grâce d''Élune, mais aussi de la volonté tenace de notre peuple de persévérer sans notre immortalité.$B$BJe veillerai à ce qu''il soit transporté en sécurité jusqu''à Darnassus, pour y être cultivé comme il se doit.'),
(98216,'Regardez ça : vous voyez comme la pierre de Goaz se met à briller près de la clé de voûte ? J''arrive presque à distinguer d''autres mots...$B$BNous devons encore en apprendre davantage sur ce Goaz. J''ai l''impression que nous ne voyons que la partie émergée de l''iceberg d''une découverte énorme !'),
(98219,'Ah, bien sûr. Encore un des meilleurs éléments de Hurlevent venu vérifier que tout va bien. Comme le mois dernier !'),
(98221,'Forgefer aussi ? Nek''rosh a assurément l''ambition de son père !$B$BCe qui lui manque, bien sûr, c''est l''armée de drakes rouges asservis qui s''est montrée si dévastatrice pendant la guerre. Il a tenté un coup, c''est certain, et il le paiera cher.'),
(98223,'Bien joué, $n. Merci.'),
(98230,'Si t''es là pour aider, je dirai pas non. L''aide est sacrément difficile à trouver ces temps-ci.'),
(98233,'Par la Lumière, ça sent horriblement mauvais ! Je ne sais pas du tout comment je vais faire partir cette odeur infecte de la lame.

Oh, génial. Voilà que j''ai mis de la vase partout sur moi aussi.

Enfin, merci d''avoir récupéré mon épée, $n. Je m''efforcerai de vous rendre la pareille un jour.

De préférence quand je sentirai meilleur qu''aujourd''hui.'),
(98240,'Elles sont parfaites. Merci d''avoir fait le voyage.'),
(98245,'Ça fera un bel ensemble d''alênes. Merci.'),
(98247,'Bien joué, $n. Merci.'),
(98248,'Vous êtes au bon endroit, et vous parlez à la bonne personne ! Je peux vous inscrire comme l''un de nos nouveaux associés. Aucune paperasse de votre côté, je n''ai pas le courage d''en faire davantage.$B$BTout ce qu''on vous demande, c''est d''aider à régler le sort des livraisons compromises que vous trouverez au cours de vos voyages. Cela vous rapportera de la Faveur du marchand, que vous pourrez utiliser pour acheter des biens et des services ici même. Voici un petit quelque chose pour bien commencer !$B$BVous n''auriez pas, par hasard, la caisse qui allait avec cette étiquette ?'),
(98251,'Ha ! C''est bien ça, sales bêtes !$B$BMerci. Ça semble déjà avoir aidé.'),
(98282,'Oh, parfait ! C''est exactement ce qu''il me faut. Vous êtes  vrai héros:une vraie héroïne;, vous savez.$B$BJe vous en prie, je m''en voudrais de ne pas partager avec vous une partie des fruits de votre travail. Soyez :prudente; là-dehors !'),
(98283,'La mort de Carnage rétablira l''équilibre dans sa meute. Peut-être cela laissera-t-il assez de temps à l''écosystème plus large qu''elle fait vivre.$B$BNous verrons bien, mais je vous remercie tout de même de vos efforts.'),
(98285,'Et voilà, vous pouvez désormais fabriquer votre propre robot à composants. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(98286,'Et voilà, vous pouvez désormais fabriquer votre propre luth enchanté. La plupart des gens n''aiment pas trop qu''on installe des camps au centre de la ville, alors il faudra aller en pleine nature si vous voulez l''essayer.$B$BOh, et souvenez-vous : un camp n''est pas complet sans feu de camp. Il vous en faudra un avant d''installer votre camp. La plupart des cuisiniers peuvent vous apprendre à faire un feu. Si ce n''est pas déjà fait, vous devriez aller voir quelqu''un qui pourra vous former aux arts culinaires pour en apprendre les bases.'),
(98291,'Tu me verras pas pleurer ces gens-là. Ils méritent leur sort.'),
(98293,'Bien joué ! Très bien joué !$B$BNous pourrons sans aucun doute nous en servir pour rééquiper nos hommes. La moitié venaient d''ailleurs de nos propres soldats.$B$BMoins d''armes entre les mains de l''ennemi et plus entre les nôtres, voilà le genre de calcul que j''aime, $C.'),
(98297,'Je ne te remercierai jamais assez, $n. Vraiment, je ne pourrai jamais assez te rendre ce que t''as fait aujourd''hui.$B$BIl reste beaucoup à faire avant que Grim Batol entende de nouveau les rires des petits enfants nains résonner dans ses salles, mais c''est un sacré pas de plus dans cette direction.$B$BPour tous les nains perdus en ces jours sombres, nous pourrons peut-être encore reprendre ce qui était à nous.$B$BEspérons-le, en tout cas.'),
(98298,'Il semble que ce soit moi qui rie le dernier, finalement, haha ! Arugal n''était qu''un imbécile. Et moi, Dalar Tisse-l''aube, je l''ai démasqué pour l''imposteur qu''il est.$B$BCes pièces sont toutes les preuves dont j''ai besoin : la malédiction n''a rien à voir avec cet abruti bavard.$B$BMalheureusement, cela veut dire que son remède ne vaut rien non plus. Il semble que la recherche d''une solution à la malédiction worgen continue.'),
(98299,'Il semble que les Gilnéens ne soient pas très enclins à laisser qui que ce soit franchir leur mur. C''est une chance, je suppose. Cela veut dire que la malédiction worgen n''a sans doute aucune chance de se propager à leur ville.$B$BVous imaginez la dépravation si un royaume entier était infecté ?'),
(98300,'Ah, les Marteaux-hardis. Oui, je les connais bien. Ils ne me reconnaissent peut-être pas comme souverain, mais nos relations se sont beaucoup améliorées ces derniers temps : le passage de Thandol en est la preuve.$B$BSi ce que rapporte ce Howin est vrai, nous devons nous préparer à agir davantage sur nos frontières nord. Grim Batol a une histoire longue et sanglante, et je suis bien conscient de son importance stratégique.$B$BPour vos efforts auprès des Marteaux-hardis dans les Paluns, et de l''Alliance à Port-de-Menethil, vous avez ma gratitude.'),
(98310,'Par la barbe de Magni, ils sont magnifiques ! Attendez une seconde, vous voyez ça ?! Approchez les cœurs de la pierre de Goaz un instant...$B$B<Un nouveau texte apparaît sur la pierre dans une faible lueur chatoyante.>$B$BHmm, difficile à déchiffrer. « Malédiction de la chair... ils échoueront. » Qu''est-ce que ça veut dire ?!$B$BIl faut mettre ça en lieu sûr pour pouvoir l''étudier davantage !'),
(98313,'Ça alors...$B$BIl y a beaucoup de choses à examiner ! Très excitant, cela dit. TRÈS excitant !$B$BIl me faudra du temps rien que pour établir un plan à ce sujet. Revenez plus tard et je pourrai vous donner les dernières nouvelles. Pour l''instant, acceptez les remerciements de la Ligue des explorateurs.'),
(98319,'Ah, l''imbécile...$B$BMerci pour ton aide, $n. On dirait qu''on a notre rapport.'),
(98321,'Voilà qui est mieux ! Avec ces cargaisons, on va remettre la forge en marche en un rien de temps !'),
(98322,'C''est le vieux Whitebeard qui t''envoie, hein ?

J''ai bien reçu son rapport. Toute cette situation, c''est un vrai bazar !'),
(98323,'Complètement envahi ? Pourquoi est-ce que ça ne m''étonne pas.$B$BBon, ça ira dans le rapport aussi.$B$B<Senir glisse la lettre de Gretchen dans sa pile de notes.>'),
(98325,'<Le seigneur de guerre Goretooth sourit.>

Tu as tes ordres.'),
(98326,'Tu me sauves la vie, $n !$B$BMon mari en rirait, mais je ne supportais pas l''idée de lui dire qu''il doit passer une nuit de plus sur le lac. Maintenant, on pourra peut-être profiter d''un vrai festin.'),
(98372,'Le guet de nuit mort étendu devant vous est couvert de profondes entailles et coupures. Il est clair qu''il a été déchiqueté par une sorte de grande bête.$B$BVous remarquez que le cadavre tient une torche éteinte. Vous vous penchez et l''arrachez de ses doigts raidis. Elle pourrait vous être utile au cours de vos voyages dans le bois de la Pénombre et au-delà, pour révéler ce que cachent les ténèbres.'),
(98387,'Excellent travail, $n. Coupés de leurs alliés des steppes Ardentes, les orcs Rochenoire n''auront aucun espoir de garder leur position ici sans ravitaillement.'),
(98391,'Je suis contente que vous soyez arrivé$g:e; si vite. La Sororité a besoin de votre aide.'),
(98392,'<Arynia examine les amulettes.> Vous voyez les immondes volutes vertes dans les gemmes ? C''est bien la corruption de la gangremousse à l''œuvre.$B$BJ''ai entendu des rapports similaires de Sombrevallon et d''ailleurs dans les ramures, sur cette substance qui retourne notre monde même contre nous.$B$BJ''en informe mes supérieurs immédiatement.'),
(98393,'Et ainsi cela continue, père Cénarius.$B$B<Dendrite fait un geste rapide et invisible dans l''air au-dessus de lui. Une légère aura de puissance retombe sur lui.> Re-bonjour, $n. Il est temps pour vous d''apprendre la perspective suivante de la nature : le félin. Je vais vous mettre sur la voie de la compréhension de cet aspect de la vie druidique, mais, tout comme pour l''ours, c''est à vous d''embrasser cet apprentissage et de le faire fructifier.'),
(98394,'Je vois que tu es venu$g:e; apprendre à puiser dans mon esprit. Bien. Voyons si tu es $gprêt:prête; à prendre ma forme.'),
(98396,'Excellent. Tu as montré que tu comprends la vraie nature du félin, et que tu sais incarner la ruse, la discrétion et la férocité nécessaires pour prendre ma forme.$B$BJe te juge désormais digne de ma bénédiction, jeune $c.'),
(98397,'Bon retour, $n. Je sens que vous avez rencontré le grand esprit félin et que vous avez réussi l''épreuve. Tous les druides doivent passer une épreuve donnée par cet esprit, même si les épreuves varient selon les générations. Je suis fier que vous l''ayez réussie et que vous ayez écouté la sagesse du grand esprit félin. C''est un esprit ancien, aussi mortel que joueur, mais je sens que vous comprenez déjà sa nature.$B$BJe vais maintenant vous apprendre à prendre la forme du félin.'),
(98398,'Alors que vous examinez l''écorce tombée, une voix pénètre votre esprit. Elle est calme et apaisante, et vous enveloppe comme une douce brise dans les feuilles.'),
(98403,'J''aurais dû savoir qu''on s''en servait pour pervertir les araignées de cette terre.$B$BJ''ai entendu murmurer que cette substance était la source d''une grande partie de la corruption qui nous accable. Même si ce n''est pas l''original, c''est un échantillon plus ancien qui pourrait nous en apprendre plus que ce que nous avons obtenu jusqu''ici.$B$BNormalement, je vous demanderais de l''envoyer à Darnassus pour l''étudier. Mais mieux vaut garder cela secret pour le moment, sinon Dolanaar ne retrouvera jamais sa réputation.$B$BJe compte sur vous pour en faire autant.'),
(98417,'Merci, $n.'),
(98418,'Merci, $n.'),
(98423,'Ah oui, mon ancêtre Madoran fut le premier roi Barbe-de-bronze de Forgefer après la grande guerre civile entre les clans Marteau-hardi, Barbe-de-bronze et Sombrefer. Ce traité a été rédigé pour officialiser la fin des hostilités et les conditions de paix après que les Barbe-de-bronze ont remporté la montagne.

Comme vous le voyez, les Marteaux-hardis et les Barbe-de-bronze l''ont signé... et les Sombrefer non.

Merci de l''avoir récupéré et de me l''avoir apporté, $c.'),
(98430,'Je suis soulagé que le grand-marcheur Sabot-tempête aille bien. C''est mon éclaireur le plus fiable, et sa mission est de la plus haute importance.$B$BJe vous en prie, acceptez mes remerciements et mon hospitalité pour avoir risqué votre vie afin de sauver la sienne. Vous avez rendu à notre peuple un service plus grand que vous ne le pensez.$B$BJe vous encourage à explorer notre grande cité pendant votre séjour. C''est un lieu sûr, et vous trouverez sur ses pitons bien des gens qui pourront vous aider dans vos propres voyages.$B$BIsh-ne-alo por-ah.'),
(98459,'<Bart déballe le cadeau.>$B$BMais quel bon à rien, ce fils de...$B$BEst-ce qu''il t''a seulement dit que c''est LUI qui triche au poker ?! J''ai gagné assez d''argent pour acheter la Vertu de la Vierge seulement après qu''on l''a viré de notre cercle de poker !$B$BJe te jure, la prochaine fois que je vois ce gaspillage d''eau de mer...$B$BDésolé, désolé. Je ne devrais pas m''en prendre au messager. Au nom de l''équipage de la Vertu de la Vierge, le plus beau navire de la Grande mer, bienvenue à Port-de-Menethil !'),
(98461,'<Tarrel lit le mot.>$B$BOh... oh là là. Pauvre Hollee.$B$BElle a toujours eu un petit faible pour moi. Et, à vrai dire, il fut un temps où j''aurais partagé ses sentiments. Mais je suis marié. Heureux en ménage !$B$BJe crois que le mieux, c''est de ne pas répondre. Je ne sais pas comment la décevoir en douceur, et j''ai des soucis bien plus pressants ici ! Ma femme a disparu !'),
(98463,'J''ai ce qu''il te faut, l''ami ! Reste un peu, dépense une partie de l''or qui alourdit ta poche, et passe un bon moment.$B$BBienvenue à la taverne du Marin salé !'),
(98476,'Vos services sont très appréciés, $genfant:enfant;. Allez avec la bénédiction de la Terre-mère.'),
(98477,'Bien joué, $n. Merci.'),
(98545,'Merci d''avoir livré ça, l''ami.$B$BAttends... il a dit que je te donnerais un pourboire ? J''ai jamais accepté ça !$B$BBon, d''accord. Choisis ce que tu veux dans ce bric-à-brac des objets trouvés. Tu serais surpris de voir combien de ces Réprouvés laissent traîner leurs affaires après une coupe de cheveux. Il y aurait une blague à faire sur le fait qu''ils n''ont pas de cervelle, mais je soupçonne que dans bien des cas, c''est vrai.'),
(98575,'Vous venez d''entrevoir le pouvoir qui peut être le vôtre. Les faibles et les sots parmi nous ont peur de la voie que nous suivons, mais avec audace et ruse, nous pouvons décider de notre propre destin.$B$BGardez jalousement vos pouvoirs. Ceux qui ont peur s''en prennent à ce qu''ils ne comprennent pas.$B$BVous êtes maintenant des nôtres. Si vous avez besoin d''apprendre des sorts, revenez me voir.'),
(98581,'Les arts chamaniques sont gardés par le clan Marteau-hardi depuis des années, et maintenant ces arts ont aussi été confiés aux nains Barbe-de-bronze. Je suis là pour aider à répandre ces enseignements et guider les nouveaux chamans qui apprennent les voies des éléments. Viens me voir si t''as besoin de plus d''entraînement dans les sorts de terre, d''air, de feu et d''eau.'),
(98731,'<Dendrite fait un autre geste invisible dans l''air au-dessus de lui à votre approche. Une autre aura de puissance l''enveloppe, et il sourit très légèrement.>$B$BJe sens en vous la ruse et la férocité du félin, qui n''y étaient pas quand je vous ai envoyé$g:e; rencontrer le grand esprit félin. Dans vos yeux, je sens que vous comprenez désormais la discrétion et la vitesse nécessaires pour adopter cette nature.$B$BVous pouvez maintenant apprendre à concentrer votre ruse, à adopter la vraie nature du félin et à faire appel à son esprit.'),
(98815,'Ce sont parmi les peaux les plus impressionnantes que j''aie jamais tenues ; elles feront des détails spectaculaires sur toutes mes belles garnitures. Merci, $n.$B$BEssayez celles-ci et prenez celle qui vous plaît en échange.'),
(98824,'Qu''est-ce que t''as là...$B$BOuah ! Regarde-moi cette merveille ! La lumière y danse comme je l''avais pas vu depuis ma première fouille dans le vieux Uldaman. On peut pas se tromper sur les marques des gardiens là-dessus.$B$BT''as rendu un grand service à la Ligue en rapportant ça. Une trouvaille comme celle-là repousse les limites mêmes du savoir du monde.$B$BOn veillera à consigner les détails de ta contribution ! Vraiment du beau travail, $gaventurier:aventurière;.'),
(98887,'Les sables des îles Sombrelance sont baignés du sang des membres de l''Alliance que vous avez tués. Bien joué, $n.$B$BPour la Horde !'),
(98891,'Les sables des îles Sombrelance sont baignés du sang des membres de l''Alliance que vous avez tués. Bien joué, $n.$B$BPour la Horde !'),
(98895,'Vous vous êtes distingué$g:e; avec honneur au combat aux îles Sombrelance, et vos efforts n''ont pas échappé à notre attention.$B$BMais il y a toujours d''autres batailles à livrer. Continuez à faire vos preuves au combat, et vous en récolterez sûrement les fruits.'),
(98896,'Excellent travail, $C ! Chaque coup porté aux Écumeurs sombrelances nous rapproche de la victoire totale.$B$BPour l''Alliance !'),
(98899,'Vous vous êtes distingué$g:e; avec honneur au combat aux îles Sombrelance, et vos efforts n''ont pas échappé à notre attention.$B$BMais il y a toujours d''autres batailles à livrer. Continuez à faire vos preuves au combat, et vous en récolterez sûrement les fruits.'),
(98906,'Toi montrer force et dévouement aux îles Sombrelance ! Tes prouesses au combat être admirables, man !'),
(99046,'Grâce d''Élune... je ne mourrai pas... seule...'),
(99047,'Les harpies ont été frappées par la même souillure qui apparaît dans toute la forêt. Je suis sûre que c''est aussi ce dont souffre la sentinelle Eralya.$B$BNous devons nous dépêcher. Elle ne tardera pas à succomber à ses blessures.'),
(99049,'Cette bannière et ce fragment de lame appartiennent aux nagas ! Ils ont dû descendre la côte depuis le nord.$B$BNous ne pouvons pas les laisser s''implanter ici. La pression venant des deux côtés serait trop forte pour Tranchecolline.'),
(99050,'Merci pour votre aide. Je vous en prie, acceptez ceci pour couvrir le coût de la fiole et de l''eau.$B$BMaintenant, préparons l''onguent. Cela ne devrait prendre qu''un instant.'),
(99051,'Espérons que ça les renverra dans le nord. Je vais demander à quelques grunts de surveiller les traînards ou toute manigance.'),
(99053,'Grâce soit rendue à Élune, vous étiez là pour aider Lynessa à échapper à un sombre destin aux mains des Pins-tordus. C''est l''une de nos meilleures, et une amie personnelle.$B$BJe vous en prie, prenez ceci en remerciement. Que cela vous serve bien pour protéger les kaldorei.'),
(99073,'<La respiration d''Eralya s''apaise vite tandis que vous l''aidez à avaler l''onguent. Elle ne survivra peut-être pas, mais elle est relativement en paix.>'),
(99108,'Vos capacités m''honorent, $C. Peut-être la nouvelle génération a-t-elle encore de l''espoir.$B$BPrenez ceci pour soigner vos blessures, car bien d''autres combats vous attendent dans ce monde impitoyable.'),
(99123,'Ah, Pal''juh s''est encore attiré des ennuis, hein ?$B$BEspérons qu''elle retiendra la leçon et ne partira plus seule, cette fois. Merci de l''avoir aidée. C''est une chasseuse prometteuse, mais elle a tendance à agir plus comme un raptor que comme un tigre.'),
(99152,'Bien joué, recrue. On finira peut-être par faire quelque chose de vous.$B$BAvec ces os, nous pourrons peut-être mieux comprendre comment une telle menace a pu passer inaperçue si longtemps.'),
(99153,'Bien joué, et rapide, en plus ! Passons maintenant à ma partie préférée...'),
(99158,'Ah. Des bougies de Forgefer.$B$BMême si je peux vivre presque en autonomie dans mon ermitage, il y a quelques choses essentielles de la ville et des fidèles que j''apprécie.'),
(99159,'Ah, parfait. Elles feront l''affaire. Celles qui sont trop humides pour servir tout de suite, je les laisserai sécher.$B$BMaintenant, si vous le voulez bien, j''ai d''autres tâches pour lesquelles votre aide me serait utile.'),
(99160,'J''aurais aimé que nous puissions simplement les apaiser. Malheureusement, c''était au-delà de mes connaissances, et ils étaient trop dangereux pour être laissés libres.'),
(99161,'Que la Lumière vous bénisse, $c. Vos efforts rendent cette région bien plus sûre et éviteront, je l''espère, des morts inutiles.'),
(99162,'Les montagnards gravent leur nom sur la crosse de leur fusil. Ça permet de les identifier s''il leur arrive quelque chose. Je vais les renvoyer à Forgefer : là-bas, quelqu''un les remettra aux familles.'),
(99187,'C''est fait. Je sens déjà se relâcher les chaînes qui me lient à cette existence. Même si je suis maintenant en paix, je sens qu''il me reste peut-être une raison de m''attarder ici... du moins pour un temps.

Vous avez ma gratitude, $n. De mon vivant, je vous aurais peut-être appelé$g:e; ennemi$g:e;, mais dans la mort, je vous appelle « $gfrère:sœur; ».'),
(99192,'Splendide ! $n, nous vous remercions pour votre généreux don !'),
(99193,'Merveilleux ! Nous vous remercions pour votre généreux don, $n !'),
(99194,'Fantastique, ils seront utilisés tout de suite, je vous l''assure. Merci encore pour votre aide ! Nous serions vraiment perdus sans vous.

Vu tous les dons que vous avez faits, je traiterai volontiers tous les dons d''étoffe runique supplémentaires que vous voudrez faire à l''avenir.

Venez simplement me voir, et je veillerai personnellement à ce que vos bonnes actions ne passent pas inaperçues !'),
(99197,'Bien joué, $n. Merci.'),
(99202,'Bon retour, $c. Je suis heureux de voir que vous avez terminé la dernière étape de votre formation avec Kar.$B$BJe suis fier de vous remettre votre premier kodo cuirassé. Venez, choisissons votre monture.'),
(99203,'Vous avez vécu bien des aventures, ici à Skywall comme ailleurs.$B$BJ''espère que votre nouveau trotte-bourrasque cuirassé vous servira bien, lui aussi, lors de vos prochains voyages.'),
(99206,'Re-bonjour, $n. Je suis content que vous soyez revenu$g:e; parmi nous. Allons chercher votre cheval cuirassé !'),
(99207,'Je suis ravi que vous soyez passé$g:e; à l''un de nos mécanotrotteurs rapides, $n. Maintenant, trouvons la machine parfaite pour vous !'),
(99209,'La formation est finie, à ce que je vois. Tant mieux pour toi ! Il est temps de choisir ton bélier cuirassé. Viens, je vais t''aider à te décider.'),
(99212,'Excellent, $n, vraiment excellent ! Vous avez fait un très bon choix.$B$BLes paramètres biométriques sont tous réglés et le mécanotrotteur amélioré semble impatient de lancer ses processus système. J''espère que vous prendrez soin l''un de l''autre dans ce vaste monde !$B$BRevenez si jamais vous avez besoin d''une révision !'),
(99216,'Excellent, $n. Je vois dans vos yeux que vous avez fait votre choix.$B$BJe dois dire que celui que vous avez choisi semble déjà vous apprécier, et ce sera agréable d''avoir avec vous un souvenir du pays quand vos aventures vous mèneront loin de Zephras. J''espère que vous prendrez bien soin de lui, et lui de vous.$B$BQue les vents vous guident tous les deux !'),
(99217,'Excellent, $n. Je vois dans vos yeux que vous avez fait votre choix.$B$BJe suis si heureux de pouvoir vous confier l''un de nos kodos les plus rapides et les plus féroces. Je dois dire que celui que vous avez choisi semble déjà vous apprécier. J''espère que vous prendrez bien soin de lui, et lui de vous.$B$BQue la Terre-mère vous guide tous les deux.'),
(99218,'Ah, bien. Moi voir dans tes yeux que t''as fait ton choix. Un beau choix, en plus.$B$BCelui que t''as choisi semble déjà t''apprécier, mais ça m''étonne pas. J''espère que vous deux, vous prendrez bien soin l''un de l''autre dans le monde.$B$BQue les bénédictions de Gonk vous accompagnent tous les deux.'),
(99234,'T''as gagné !$B$BMais une seule victoire suffit pas pour devenir grand maître de l''Arène !$B$BFaudra que tu battes TOUS les monstres qui vivent dans l''Arène.'),
(99257,'Vous avez réussi, je vois ! Et quel cœur vous avez récupéré. Je suis ravi de savoir que le passage des siècles a si peu terni le travail de cette pierre précieuse.

Surtout, c''est une découverte prometteuse. Il semble bien que le mana soit éphémère, mais qu''une pierre précieuse soit éternelle.

Avez-vous hâte de découvrir la suite ?'),
(99258,'Ça a marché ! Ça a marché !!$B$BLes mots me manquent, $n ! Je ne m''attendais pas à ce que ça réussisse. À chaque décennie qui passait, je craignais que la moindre chance qui ait pu exister soit passée.$B$BCela vous semble peut-être sans importance, voire banal, mais soyez assuré$g:e; que pour nous, cela change la non-vie.$B$BJe vais commencer à planifier la suite. Je n''ai plus de tâches pour vous, mais d''autres apprécieraient peut-être votre aide.$B$BMerci. Vraiment.'),
(99260,'Merci d''avoir sauvé Fillion, $n. Je suis sûr qu''il vous a dit à quel point les données qu''on l''avait envoyé récupérer sont vitales.

Sans ces données, nos chances d''ouvrir des voies de voyage sûres vers Azeroth sont sérieusement compromises. Nos espions nous apprennent que les Façonne-vent se sont eux-mêmes procuré les moyens de traverser les plans, et nul doute qu''ils veulent garder jalousement ce secret.

Comme toujours, leur orgueil dogmatique passe avant le bien de notre peuple. Ils ne valent guère mieux que les Al''Aketh.'),
(99326,'Excellent, $n ! Je vois que vous avez fait votre choix, et quel beau choix.$B$BJe suis fier de pouvoir vous confier l''un de nos chevaux. Je dois dire que celui que vous avez choisi semble déjà vous apprécier ! J''espère que vous prendrez bien soin de lui, et lui de vous.$B$BRevenez si jamais vous avez besoin de nouveaux fers ! C''est offert par la maison.'),
(99366,'Excellent, $n ! Je vois que vous avez fait votre choix, et quel beau choix. Je suis fier de pouvoir vous confier l''un de nos meilleurs et plus rapides chevaux. Je dois dire que celui que vous avez choisi semble déjà vous apprécier ! J''espère que vous prendrez bien soin de lui, et lui de vous. Revenez si jamais vous avez besoin de nouveaux fers ! C''est offert par la maison.'),
(99411,'Fantastique, $n ! Kyle est rentré dès qu''il a mangé et il est allé droit au lit. Merci pour votre aide.'),
(99670,'Mon aile droite !

Il semble que je te doive une fière chandelle, $gmon jeune ami:ma jeune amie;. J''avoue que je me suis peut-être un peu trop avancé avec cette dernière aventure. On nous croit distants, nous autres dieux sauvages, mais nous sommes des esprits immortels des étendues sauvages. Bien des menaces ne nous effraient guère.

Mais après avoir vu de mes propres serres ce qui est arrivé à Velician, je connais désormais le danger tapi juste sous nos becs.

Je dois m''assurer du sort des autres demi-dieux au sommet d''Hyjal. Ils sont bien trop silencieux, et je crains le pire.');
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`)
SELECT q.`ID`,'frFR',t.`fr`,0 FROM `quest_offer_reward` q JOIN `tmp_fr_or` t ON t.`ID`=q.`ID`
LEFT JOIN `quest_offer_reward_locale` l ON l.`ID`=q.`ID` AND l.`locale`='frFR' WHERE l.`ID` IS NULL;
UPDATE `quest_offer_reward_locale` l JOIN `quest_offer_reward` q ON q.`ID`=l.`ID` JOIN `tmp_fr_or` t ON t.`ID`=l.`ID`
SET l.`RewardText`=t.`fr` WHERE l.`locale`='frFR' AND (l.`RewardText` IS NULL OR l.`RewardText`='' OR BINARY l.`RewardText`=BINARY q.`RewardText`);
DROP TEMPORARY TABLE `tmp_fr_or`;
