Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026010;
	b=Bnqu/E8Ehg3SvVTHBden6QI/1LTCOKXnaraWUOtu7AmZRTmOYl2B37YEGaOAQJPEj8PA
	 tG/k18akAGH5lCTP66RwGjT5EPWdEqhCDhXuwVfeeuM6omDRKf1Yh3TbJ6enC+RzLepkx
	 /tT/OCphQoew8gxeOivJIzGyZMOz2zyLF4Pn7yJy/RvDjlYJpWInyJUG776X5sEQLuLtq
	 U9+o4XsfFhDjwUSpsvp9e/knHqeDoUCORodkehb5BuotWPUTCVtv6CH7rvT2XJNrWoR+v
	 MCTG2TNtrDj4Lrg94IQe98JkovbMfreuInR3yW1x/ozxMEcTmLhNUhNX4VcNNsg1QFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026010;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mySX42IompA6KIu7Kdkz4kxK7KE1iboBDu4BpazuHbg=;
	b=FCHfk7VpxA5UULU/KZaSCpnsA5K7U/7zykqmGSe8CAtNSQlKEHiimPuyghj2fTqqVTtP
	 ygEw+EySMVfvmhyS+CcgMrZ7ltLjJ4Pe4MfTmTw7qOBXz902dbrMxNuGfJehuINcWoLjp
	 9wmi6Ar0Qi1gZ6Bxe+vB4k1DhICn/XPmrMBO76Pr6c67i0m0MlNZcfn12mrlcOVh+8xD8
	 Sa8YDuphu9oehLX5oLHuThTUbjhKfPbusW0LGvX9SuuPxUeRjmMxzQlNFiPlATx7MdP0U
	 125iA3mia+dXC0U2ZFFFDy6WahVxTw5DVn7X4qFIsLc0JbB2+tyqeHcJtf8VqbFZHdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lFPyX7U0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013009.outbound.protection.outlook.com [52.101.72.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A9A606A31A;
	Fri, 11 Dec 2026 21:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lFPyX7U0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vzBA+DLUgGBKHzpIbLy/gB68XrwcPyQL3ea+0izr1xwRajwVr72nXaNwliJF4/QjQgViBeBmeB9wKiFRAuVoQbZQaY6V3J6Q4Ty3knblCtkE5UgJUwcKlsjpuEXWY3EO3y/w7YWaMHyDIq11N1QrgkSB956JS3K0LK/aYE3mTlgVEUCbwKFcWXQvxiYgByX9i/T64h/Q1OW35S/xUAf7mReoEjw1+4PCujd0PJYArxiJ4d2xC9tzlztvsr31Z17baKjPV6nY+N9jftlwIC4nHQrEGs750zZ6aRbX7d7ifPiuVRpz8T70o56drNjR66ozx6XqR3oxy/4XXrDm5VB1Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mySX42IompA6KIu7Kdkz4kxK7KE1iboBDu4BpazuHbg=;
 b=VCsenl52QBmPSzewvxR+dz/7P6NP/XGmhprh69qstDe6qWbAXfteVpKUH6bJzwmKc+HLWyHNuk22zQ+m4enzvp/VwP6FQQJWeV75WFA+JWNtRkStaG3NnBeYnpg+NaB9HoJnN74wu461sLP/vRZSxG2Bx7pue6fRTFTTQ4TqV7lP0XeHr07hK9JO3W2qlGLz4V2gg4OFFa+7AHKIsNehGj2Asmwc8ik2Gos9Yex8PYBFa4EjI5CFV1IKnUAodKeX1fETp91wADgwS08kqz2YZ8zDDzVjdIMIiyk6LPqW4kY6+AKI62XgBoXJVisICIQM9s5v/5XNhCJuIYWdnvfY0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mySX42IompA6KIu7Kdkz4kxK7KE1iboBDu4BpazuHbg=;
 b=lFPyX7U0+bZOnSDnoi/zJMz0hcVyj4G7ciGleeHjFp7LiWSIGYgzCUOuVR+bisM9sZM50X0BQl+Ckp0ftcMIH7Ey74iRBgj5Sd38zsyUmhqESNuy/goNNadfnxhDof3d5AiM92s71RL6rJISBtqc3K0NS5jlYL/0ge7pPlrJVcoahHnJaE6/EZw/lsIQTYKYhJElZVAM6AFFzSCiirts+kCDOCWpKk8o8Q14D1CqRjOiOz0zoiVZ7g7Ep/M7WtuPY1xdxtAki6/8Y0kpO8yu6x1TKM3p1RnDz3MnEANUnefvHaek0Pd0VkeNnxvoYOB5zRNlbqhQJzVHjwvJr3D6QA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB9096.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 21:53:26 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:53:26 +0000
Date: Fri, 11 Dec 2026 15:53:16 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/28] dmaengine: bcm2835: Support dma flags for
 multi-beat burst
Message-ID: <axxwzJPaGfaXOhBM@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
 <axCioYSJjW4EAXd8@SMW015318>
 <axqVdCya06yQCp6s@apocalypse>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axqVdCya06yQCp6s@apocalypse>
X-ClientProxiedBy: CPH2EPF00000136.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::617) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB9096:EE_
X-MS-PublicTrafficType: Email
client-request-id: b65935b5-4748-42b9-80cc-e6524ec7c2b5
request-id: 75e784be-779d-4580-d104-08df57d12f1d
X-MS-Office365-Filtering-Correlation-Id: 75e784be-779d-4580-d104-08df57d12f1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|261026140227099003|22082099003|18002099003|261028144727099003|261026121527099003|261026135527099003|261102123227099003|261021121427099003|261021133027099003|261022113327099003|261021123027099003|261022105027099003|261009223027099003|10067099003|261022115727099003|261021135927099003|261022075727099003|261021130227099003|261026130827099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ktLAeaZ9nGlbx1tnjMDWGV8f1Ox+ufHrFrbFy1tUxK1zvNV3y2qMuD2HsAUczZiga7IGdfxrCdoySoSIXbJZbLd3lklkQaw6urtSHRn6I9TcxTP+9isFnXKqsGNmTDCSwTVRN3UEgVYjVKftlLgcsdULb2lvBd+AVl/gZA5KFHoi2MNsoWnxxtBLz1MW97SWBfLK27jy8uIanOc8NhQ9QeyQgWzsowvpa+LY2Is42/kST/KLkEL08qoytEa1oUqxCZlHx1GvlNXEwpT1MpHrIUIdKXTBDjGRWRv9mCTm3PpnJIclFNAvjAlUjS6sATMFE2C5ok6YC0YpDXB/URmanxD7xOTC4DkMexLIRw+7zs+8wV18qPRwr17Zdn1LnMo4QX+7fwCf5q+BeN68EtUTLQrzp0R+IxIDWJVDxAPD9p4AAs8s6dOZPrbjRc/sjZATa/RclkRZiPjGKgHrRDmyGNIKvnD9sn92jzuyHM+9Ilv3quiduMnFmL+t1IsEHJrHIZpou7UgzOY2koej3wJ1DmnWYtfItTVtKiI9KBN9j7zDfbxt/p0I4M3Z5CZp2ZNe0xdKkARyAbDw4QBBgdEmfBK4bLXO8t98h6fXWolh2hFQYeJ+/edGIfQzOugH6+uM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(261026140227099003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026135527099003)(261102123227099003)(261021121427099003)(261021133027099003)(261022113327099003)(261021123027099003)(261022105027099003)(261009223027099003)(10067099003)(261022115727099003)(261021135927099003)(261022075727099003)(261021130227099003)(261026130827099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?moO1c6eMIwCNUkYwz/FG41lvhd24dQ094IwzcvxN0XW3TiSE+3+UqU6vCqU5?=
 =?us-ascii?Q?7Kx3kk0Xc6+e80bKtH4AjfWfC6CSucmLPUnnFF1GhwRlFcic97hCnl1GnI5x?=
 =?us-ascii?Q?A1Z3syZledfKfwUPMy9xZvPimySNmWpb4lAKoqwyU0ewKohmGQUj6aavV/pL?=
 =?us-ascii?Q?WvGK6a/eeOGY4nCxAyDtEPUFkew3vvATVc8JgZ8It88hmdmkd+ZpsXVmXz60?=
 =?us-ascii?Q?XA+nN2qMu+HnmoXbKa+B8ODQ9T1oUOG5ZyggkY3zaqArkvqcO/+OHmFNs8pF?=
 =?us-ascii?Q?HGNwfVemmK+kTlH6N6g9FOQDxh5ATMcMC7uxIqTiUbsgb5t0pD9wb13TYeSQ?=
 =?us-ascii?Q?N+93PLeCYG2fma+5DAZCEIOSj+ymyAGY1/d4anZ3bQ5tba2/HiF0NjLBwgqq?=
 =?us-ascii?Q?J88wI+TEwy7X2abuhnWBRjzimy5JLe5KW7yd2SyiHoWI9YmQcH5iF9ioS+KB?=
 =?us-ascii?Q?er+cqCE0+BZt+F5frl4hn0euXTQT3Cu3Ub7ZDg08AHR/Ue3stsV2UCfOoqwY?=
 =?us-ascii?Q?XgiRqSwjvwGMgQOG5mmu4YMEm8FzdCV+cS+RajfZL1bWFdJPp7kWfh832LzY?=
 =?us-ascii?Q?Kp9ZNfl3K+2iqwwOhFdDJe7z9VYOYh0maagb8JD0KXAHNsBOmgKaUd8Qv2pg?=
 =?us-ascii?Q?8VL2831occhFRQf4yc2wTm5uKhlz7p7Ub/XMcGnpXUKNHQbyny18jl+sojds?=
 =?us-ascii?Q?EPGgpP01sVkCuBunY0mF43HLKSW1vCLaVvkH/mIqldT5JwW6WBFHeSSzpyTA?=
 =?us-ascii?Q?rGoI+XAFPn73r5KGE4TaxYtgeG5vsF1dSTpif6pCusYsLpE1sU+NnaRq4Kfh?=
 =?us-ascii?Q?7NrA8RUxeFh/jcSQOz1vv4t1DLwC2hDEydOepMmxHZK5LbOK3dQx4O8PiIWq?=
 =?us-ascii?Q?8o3EDXhFQ+cR85UaJo4i9U6rYdos62Q/0gX2naw38CSwrYD9GQs13R5qUQGr?=
 =?us-ascii?Q?dWByBMlZ318tVeYZDeTMRumvJjhk/lP1Gx/AhmWNqMclrcCyIVfTTZzzdaZC?=
 =?us-ascii?Q?FE3AFO5UHVNdvHactmiAl5qJYEtECqc6NgmJ/26ELa5jYrYG9gTbS2E2+R7q?=
 =?us-ascii?Q?LMphFKBWKhzkC4mtrd/1rgkjY1JkOWy47T4ONH2UumAU3IDkc61Ta4RrseM6?=
 =?us-ascii?Q?a9/oH9qiiHTMEapsdA1tECs/TwZ56PHPkGFRdY9Upr4eVcilKx5xLDbTG8Tl?=
 =?us-ascii?Q?wu7kmosbwKWQbSzweDAkzUUQQpTKYCVFUfO8cojlOG9/Y40cIN1rWGbJ8Sb6?=
 =?us-ascii?Q?UG2vwlwDsGsj4mUTb+Gq7UsWuJ95rAlXwt5loE3b67xs1czkVopleASF3pBR?=
 =?us-ascii?Q?jhFDv5E3wBvmasKZNzsxhFDoZ806zamX6UtCEXL1+JTbj2wBN5iHq1Po8hAW?=
 =?us-ascii?Q?qRoZTV92Jgr7jkyz9gsYLqunlJ4Z9WVntF8ggmJ9RkPkSCpVgseuAsMGUlWy?=
 =?us-ascii?Q?oDPcygCuApzcexYmO4Fitky786Ix8UURrhQtlNqADdQPnW7sRbJSOTCyJ1Ne?=
 =?us-ascii?Q?joUshKAfboMC5cMPx9mqFBmHw06a51z9a+87dtCrZdQZOpPrJnYGG4k0pWHR?=
 =?us-ascii?Q?JV2y+pDJpVXitnXM4YKH8Y+evxky2fkA6tHKUtbLduEv9mQcCAgCEq4u3dXD?=
 =?us-ascii?Q?yZX4xELEI0xw0hBJqdXAEn9MrLt5U2NsU+sH/0NC5oDyEywOm3XZzmS4UpXs?=
 =?us-ascii?Q?eS8GTg6JPDJ3vfpE3gGaZe5n7508sFzZXmZOAzvedk04+SyF+iFRUl9dBSse?=
 =?us-ascii?Q?oms01wsQbRQPNHa/IMKusVeJcKzNebbil3pBZozck12oC3lD66Zb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75e784be-779d-4580-d104-08df57d12f1d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:53:26.2758
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4Yp83K/bnkHuIPDabnbOG1Zk5E5G3nncEog79Er0OtQufBGv1FCS5EPl/ZK64PKbYy9j94eASsiMQmrpSllpHXpZS4nG84hAECpSbnroibSfAIuciLf2DuY5UPu0pWjG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9096

On Thu, Dec 10, 2026 at 01:05:08PM +0100, Andrea della Porta wrote:
> Hi Frank,
>
> On 16:58 Wed 02 Dec     , Frank Li wrote:
> > On Fri, Nov 27, 2026 at 01:21:55PM +0100, Andrea della Porta wrote:
> > > From: Dom Cobley <popcornmix@gmail.com>
> > >
> > > Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> > > This improves DMA performance and is required for HDMI audio.
> > >
> > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > ---
> > >  drivers/dma/bcm2835-dma.c | 12 ++++++++----
> > >  1 file changed, 8 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > index 7bd1fbb2c36d..d65a93be5fa1 100644
> > > --- a/drivers/dma/bcm2835-dma.c
> > > +++ b/drivers/dma/bcm2835-dma.c
> > > @@ -165,6 +165,8 @@ struct bcm2835_desc {
> > >  			BCM2835_DMA_S_WIDTH : 0)
> > >  #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > >  		      BCM2835_DMA_D_WIDTH : 0)
> > > +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> > > +			 BCM2835_DMA_BURST_LENGTH(3) : 0)
> >
> > look like burst length is 2bit, why only use at bit30 to controller it?
>
> Actually, the burst length is 4 bits. I agree this is a little ackish (just
> like all the other flags added to the DREQ cell of the DMA node, as already
> pointed out by Stefan), and we should change thisi to allow for all the possible
> burst values.
> Moreover, this is the right moment to do the changes, before freezing the DT
> bindings which are ABI: those flags are documented there. Regarding this, it
> would be great to have a feedback from a maintainer to this:
> https://lore.kernel.org/all/axa_JW8F6yQPeZHX@apocalypse/ - should we move the
> flags out of DREQ cell adding a new dma cell? And in case we want to add the
> new cell, should we maintain the downstream encoding as a (undocumented) fallback?

New cell look better.

>
> We should also ponder about the cons, and I'm not only referring to
> compatibility with downstream, which is a desirable 'feature' from the
> user perspective. Please see below.
>
> >
> > why not use dma_slave_config to set burst length?
>
> We can easily implement the maxburst field passed via dma_slave_config, maybe
> falling back to the proposed ackish beahaviour (if we decide compatibility
> is important) in case maxburst is not set by the consumer.

I perfer use standard dma_slave_config()

Frank

>
> In that case though, we'll have to fix all the consumer drivers:
>
> - bcm2835-i2s.c: it sets maxburst=2 but DREQ threshold to 1, which is a bug
>   to be fixed.
> - spi-bcm2835.c: dma_slave_config is allocated on stack and maxburst field
>   are not initialized, so the DMA controller will set arbitrary value for
>   the burst, causing all sorts of havoc.
> - vc4_hdmi.c: it also currently sets maxburst=2, we should adjust that value
>   based on the SoC: 1 beat on BCM28* and 4 beats on BCM27*, presumably
>   discriminating based on compatible.
>
>
> I think all the aforementioned issue are quite easy to be fixed, please let
> me know what your preferences are.
>
> Many thanks,
> Andrea
>
> >
> > Frank
> >
> > >
> > >  /* debug register bits */
> > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > >  	u32 extra = BCM2835_DMA_INT_EN;
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > > @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src = 0, dst = 0;
> > > -	u32 info = WAIT_RESP(c->dreq) |
> > > -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > >  	u32 extra = BCM2835_DMA_INT_EN;
> > >  	size_t frames;
> > >
> > > @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src, dst;
> > > -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > >  	u32 extra = 0;
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > > --
> > > 2.51.0
> > >
