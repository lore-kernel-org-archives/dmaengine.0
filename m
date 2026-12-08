Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742640;
	b=gXLyProtNJ1dqv/2nROiVJs+uZikCKd03rUg9Un9B2UDejCVltwP2UlsU6G6JR8KkKEm
	 Vwk+wDXTbLqNvEj2HCqv4ijXvnXcgRBmFwnrwuUwtxfGGCB1vcFU/onZNQet+GPzirFCp
	 HqDJ06JEXf6Bd8mOYOB81Q+5gmXt08JdOxs8ZpePfqVlVkQ8RV2Wz9Wg1veZOuwxdCjeG
	 LUFRjvJ+4ku/pV4lPCB4ddIrjKBklkeQMyrAJHHRTTO5HPUs/5cAZUE6peHjfKvcxeLr2
	 ecsehY8ewGC9Syj2z69FxH0YVnyVk049rH4bmkjBQvVFfBhah+xwnSkKGwlUrmKMGCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742640;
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
	bh=H0/qGXaXOvueaPTejrS1Mox9/09gt3jpqRQH/Qn5ZVo=;
	b=n9XQn1Hifxe7s1F5c8KmTGl6gGDzsI8AhObP23QcfI1A9CGDJWR/EX+M4GuAXxqYRvd3
	 4qaus6UwvpnWCx0hePfMLxftHGtsPqbzMopmHM0Wo5pubolBP9NBcVIouYgpqzpt+26NZ
	 VkUTKVicaAVxfEezknCTTWVkHJAoHDm0pV1IIQupVu8J3wfEzbIa/BP1JajnJkJnfTks8
	 cuUyCiV6AiyFis8dczzVwgV6E14C7rx9muaC5SJECqitMNErGaFAdpFjg1wiZCPpcfEuj
	 E1TmSS1NSYPio08zlA4Mk+NynEvUWjdmNuQukSplZt3LXHWkWY2OyJCrmkCyg9xE12g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qjPMo3GL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.69
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012069.outbound.protection.outlook.com [52.101.66.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15036606A333;
	Tue,  8 Dec 2026 15:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15036606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qjPMo3GL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XOtUj8hZUG16sKQ4X2BHMPpAeDH1Aac9My8kvneNpvvU22bWmHOPdh0tug3+skRCSQOcOCzW62bxcOxccMpuiETHtqvWqN/o4BP1pB8jqI6SMFrLWoYh04tYgorgMk6uol1Dcz2fEoPj3GCNippJxzcOHvkofhLJcEUgrcqH9Ly7JKUVPminxTcWAkXMk4xwmvbZzARaNJji1HHhyf5N3N9tuwA/b0FYdPq6nBBg1zTTZiE5gyTjZpXsfLWBsZKSj0gLYSObq9kAL1lr68wZoIZOXhoscoD8Mr5xFyjLUQ53ZU3kHyogUzJ2f9Bfk3mpDOwzY6U6GAB5eJLkE0h8xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H0/qGXaXOvueaPTejrS1Mox9/09gt3jpqRQH/Qn5ZVo=;
 b=XRZ6gnOWXQAYiKeB8c747Ybs5N2BYbGDiBCriFq9OYGl5RN0x5IR/KYdnR83IoTEjdzCYl0OiLyh2K7qeNUMEOHxRFInoIUN2V7fX6v/m7viwMlPYNstJm4RzKDwhlqkXGF2OYtRZn8TeJGGgAIA6eUnEziVo5vwStKBMsISfKKis8x578Eri6XNr3Ut+OWnscq8e+LhHH9Xy8hiXA+dQYFZZo2613FiNExBX8IvstiHvLt8fACcQoBspXkSb+NKR4BzK3mAH5rPkGa706ZV40kZl1Wb80clN7miJ3wJEc8ZiMtJSgXHhZBTNtOgj0H/Kqq7V1Jgfv9AXcYM7fqvCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H0/qGXaXOvueaPTejrS1Mox9/09gt3jpqRQH/Qn5ZVo=;
 b=qjPMo3GL/Jhw5o9AJEJ9MtdYhV4IDx7EQUg+mNqcHOCrIEEcD1OA1xIZSZHuwj8dHq8EOHigSb6NhRFC2FXNno1gJbjZG+6kmElKSm2EUmtdXkTysboRocMsW6niPvrgUzzf/q9R+8TbOG5/ApQ8jK4YtkF1lAJHkm9sC93lIj7YWCtmSlFeGsv79S52GTvqdb1LTBl9QCCTAXJipoXiGjJrgQtlnCjmTgLRqJdbBwAsPwJFAb4VUeh/kQcJrR7FQxxivROR+8yS5+QZPQ9wBZMEIkYSpiKrW9OfOpFmEplhyqH94KghkL1HrwWlwllVnHIxcB2pzzapRvibW/rWMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9506.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 15:10:36 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:10:36 +0000
Date: Tue, 8 Dec 2026 09:10:29 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Wang Haoran <haoranwangsec@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] dmaengine: reject zero-length scatterlists in
 prep_slave_sg()
Message-ID: <axgd5XRuGbw0bg3c@SMW015318>
References: <179672160323.22232.1845051240010677820@whr>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179672160323.22232.1845051240010677820@whr>
X-ClientProxiedBy: CPBP307CA0013.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9506:EE_
X-MS-PublicTrafficType: Email
client-request-id: 177c4dd1-321b-4315-af85-29013aebbafb
request-id: b4e800dd-5c5d-4306-2bd7-08df553d69cd
X-MS-Office365-Filtering-Correlation-Id: b4e800dd-5c5d-4306-2bd7-08df553d69cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	oVsx/YqaBSJimGEzazBCevmJTnc9nctHForW/lDIM7mxkhFgXIKH9mjqawtlMshAAF908lWlzXCbFTijh4Ci4yiBo7/CPA9G3jY4+SJbdN+JP1Ogujwcw35D+9AxyZY9/65z+YaBFsF409wzXKMoH69ijH80Mu/pUCpvFBm50Wqi/g/uAl5iNtBSm6OGSa7cwm6rQbKPnEiFlOcYPyOXKXX+r+Kc76xXvU1ri+f9yCIyGVuL37PfvfTqWrHt3V/6Si3ecF3hG5qGdKopvZakqp9ukRIVHOPsz+MFmuVFwYtlN6sWXk3090peKCMjpLjZ05vMsGXgBq+7OnYwgWeMegmIq1LjoX2dcUcSfaPxP1pnIxQzGaKPQytAQ3Jt3cOmI8zGA4F2b8n1gAPQPSWXwjCN1bQoubUwZwTdA9gDlcp3wRvlTckVN4/cJMNlj/GMRRmDAgDnkD3GU4DJc4jmT1MQPpL0JMdQ2cycOWUvZ10TOyhEN6OmEqB3vDAGd4yrQv9hgcNjtX3b1hAqOwaO/++rLcO+JXnP/kZmnQ6AtqYwHbbGcjHqY/8Qk4X3K6wl22DXFqnmb+IEv7z8ODg2JmG0fUw09hrfNpKVq1DKnnnmKYy0N824Uec4osXYfARe
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YRzgOCxkassXAAc6Hs8TKYZaCl/ruwl8xzUjL1ewpw8pTp3bGgAS3eHHJx6d?=
 =?us-ascii?Q?wCBu8uEUuWC5p2NFqHJNfaDB7C5dlWEE6D4DyUC/xi8g0n+4EGO2EWi3G58b?=
 =?us-ascii?Q?PqoqVtOMMAg7LZbdTFYc1gGW17NNAsa0MCZcCNFYO8clOkmz/4EchlKe5B7z?=
 =?us-ascii?Q?iSVcA2Wuj49XMdJLgpeHL6a/7+Ku/cPvHYTjYkZ8yXma2vrY3FSBSqQPQBOS?=
 =?us-ascii?Q?pgfSzhBakqmikPcCQYqTUGKy90xMoKGE+3fXe9I6x+3GWMBAqHJEs+NJKLqy?=
 =?us-ascii?Q?1mxcyX7eHZTysd9dTicSzAq45t9KOREgDED4wPkm3RoXy9/wa/ogUAfxWEyB?=
 =?us-ascii?Q?g1nVMTnsX2kKfNeuhlZgicp7/N14SNpPCQXTJZsIsqZBzeM4n5ymUGvWlKZa?=
 =?us-ascii?Q?MK7ARXOCI5dflc2JeLMlHkQCrGKzF4fXvNe0TLFGAuaT8es/H5SX1P9dxBfH?=
 =?us-ascii?Q?rvZLBaXy1VC2fbJNYU4aVYter/ysuczLOeddXWK3nv20PHZiT3ldzVg3DS52?=
 =?us-ascii?Q?m8MheCRxGiytQ/axTzr0WCfu2luH7mhwJpACjjWS1YCV/dMVgQ9Za1/EiZKn?=
 =?us-ascii?Q?lj/VeV2Jke57WkfSxO6Yp/xEToXZ+r8k9ZSDMXc8WwOUpBKN4uQ9GNfrs8gu?=
 =?us-ascii?Q?7ck2trRcDNWCifgrpZRQS2QhPF87u4ly59fuH1iO9INPGdSKF4x/ieN/S+tQ?=
 =?us-ascii?Q?OZtYYVTwuZsxsGWyyh13J/TDAvgkBmTfZHBgoCmEoNI38qbZOpCFaP67vIBa?=
 =?us-ascii?Q?3pD9Y+la7NM+8l9W3wEDH9wPNIGcaKwvFVLK+DXBj+deTQZGPDDvYw6DEXqm?=
 =?us-ascii?Q?pOfDUQNRaYoS8kLJ1+0IAFckEpWHzWGEb4SiGFQwPIE6DDeAW/aUVFoHRi7u?=
 =?us-ascii?Q?I7OH/A+OLhMv8lD76BBvxZmJRmYep2cbzKVr/kb8Lr19XPHGRlo60wntNpRX?=
 =?us-ascii?Q?P+Lr1XyTJFwdlIXbx/5OPEuyGYcrElkMdJCenGYGWwYLdxGHPS04rdNGW0Jt?=
 =?us-ascii?Q?cO97r0QX8p/hqbUEjsSup4zbqw2nU4CMlGTGIEsE/WMM9Ml81cgqHrHqOLi5?=
 =?us-ascii?Q?riFFMVJDPwRpoBTzVsLY04bWlB3hsz1qZc72hGetvPjy+5MJHtTZ58H4ka94?=
 =?us-ascii?Q?3YyK1MSGPtRQ87dE3mqxWe7/4EM7iFn3M/oToY+I67HtL1AE2rOp69TBsBzJ?=
 =?us-ascii?Q?0/fPjWFQsFHB905Nqea9yDTUgvMRLMue5h0j3kr9vhJz/ZI/qXkR4KMUDcsS?=
 =?us-ascii?Q?PTvh7xNPQUzfbRN2uoMxLZsuU89DEki/U3tz58d9nso1bamuG3P0FhYJMpXM?=
 =?us-ascii?Q?WWlixYcvhGvSVWW54my6GUId90QahKxZYQ3P8WM9HhLo39ECrzckJzwnV9wT?=
 =?us-ascii?Q?yqpIIod+FGU8BCCN8SUpjNvYzysoyIkU7cakB6MtM6Nz08n4N7VXNZH3BRnV?=
 =?us-ascii?Q?toW/IUOnhVAu1Ag2jMHeiJj0ArW/kJsyn8wKCbe2dlApBOO1ZfBWGVdUfbdG?=
 =?us-ascii?Q?h9AJ7LCxZ48AvHvaWo47ep6lNJTfpGhOGCX7e4R5Ptm9I0ufDI2a8x3VNqQL?=
 =?us-ascii?Q?U8DBxBB0F0cvFfulZIz/8oajICxO484bB7B/1fG7WQDGqbHYuAnU51YeRheL?=
 =?us-ascii?Q?vXCmiuPEa0WQzfImWSB+LXocHqgFlzuOcbtYRcBvjzjNfcWU4Gm0tvbAt6/w?=
 =?us-ascii?Q?5+vrG9TiArEPKHB00vlvV4on/9L7lB/aO3jsGHHG3Ddih08vg6dkQQ/7sjMj?=
 =?us-ascii?Q?KgJtRutrcN3zKddOgPeQ5j5rI1qXdoZ52nICbX2qpPxLHn7JS82n?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4e800dd-5c5d-4306-2bd7-08df553d69cd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:10:36.8440
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IDtcRHkMJ2BZ8HMz/9knbJefHvjpoD6mOM/ARZMyNrtQ/bVZUBycO3A//MVrxYTAhFDceeoElhfpPhF4pQ64fPmR3Qy7vsyb+aJZNmv7PNnCEfBKnb9pFfTqbvsKYQrA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9506

On Tue, Dec 08, 2026 at 05:20:03PM +0800, Wang Haoran wrote:
> dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver's
> device_prep_slave_sg() callback unmodified. Drivers that build their
> descriptors in a for_each_sg() loop without checking sg_len then create
> a descriptor with an empty transfer list, which is queued as if it were
> a valid transfer.
>
> A zero-length scatterlist is meaningless, so reject it centrally in
> dmaengine_prep_config_sg(), the common funnel for
> dmaengine_prep_slave_sg() and dmaengine_prep_config_sg_safe(). This
> avoids having to add the same check to each driver individually.
>
> This issue was found by static analysis.
>
> Fixes: 16052827d98f ("dmaengine/dma_slave: introduce inline wrappers")
> Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> ---

Thanks

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com
>
> Changes in v2:
> - Split the two independent fixes into separate patches, as Frank Li
>   requested. No code change.
>
> Changes in v3:
> - Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
>   rejecting zero-length requests here already makes the empty lli_list
>   unreachable, and that the guard's early return would wedge the channel
>   by skipping ls1x_dma_start() without completing the descriptor.
>
> Changes in v4:
> - Move the zero-length check from the driver to the core
>   dmaengine_prep_config_sg(), as Frank Li requested, instead of adding
>   the same check to each driver. Drop Frank's Reviewed-by since the
>   approach changed.
>
>  include/linux/dmaengine.h | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> index 805668fbe437..b29b86124924 100644
> --- a/include/linux/dmaengine.h
> +++ b/include/linux/dmaengine.h
> @@ -1075,6 +1075,9 @@ dmaengine_prep_config_sg(struct dma_chan *chan, struct scatterlist *sgl,
>  	if (!chan || !chan->device)
>  		return NULL;
>
> +	if (!sg_len)
> +		return NULL;
> +
>  	if (chan->device->device_prep_config_sg)
>  		return chan->device->device_prep_config_sg(chan, sgl, sg_len,
>  				dir, flags, config);
> --
> 2.53.0
