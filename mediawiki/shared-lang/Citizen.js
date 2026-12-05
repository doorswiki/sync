/* All JavaScript here will be loaded for users of the Citizen skin */
window.menuIconConfig = {
    popoutData: [
		{
			heading: 'Affiliated sites',
			items: [
				{
					name: 'DOORS Ideas Wiki',
					desc: '', // optional
					icon: 'https://static.wikitide.net/doorswiki/6/69/DOORS_Ideas_Wiki_Site-logo.png',
					url: 'https://doors-ideas.fandom.com/wiki/',
				},
				{
					name: 'Chinese DOORS Wiki',
					desc: '', // optional
					icon: 'https://static.wikitide.net/doorswiki/2/2c/DOORS_Wiki_ZH_site_logo.png', 
					url: 'https://zh.doorsgame.wiki',
				},
				{
					name: 'Portuguese DOORS Wiki',
					desc: '', // optional
					icon: 'https://static.wikitide.net/doorswiki/5/50/DOORS_Wiki_PTBR_site_logo.png', 
					url: 'https://pt-br.doorsgame.wiki',
				}
			]
		}
    ]
};

mw.loader.load('https://dev.miraheze.org/w/index.php?title=User:Splatched/MenuIcon.js&action=raw&ctype=text/javascript');