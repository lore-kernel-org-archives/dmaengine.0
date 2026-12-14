Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797287627;
	b=Oz7+Gbuv11/S2IL0MYhFtXFYWiqNOJGEbjZpX9Pd5qmS2labwZ9cJ2dXFaGdhDfxXBNi
	 FX8kGiw2hzR87AZ+hhZGAbO9a7aLNhXEGZZzUQSVfJzeMrTwORwp4VOgokj/xzZ71QpJ1
	 hxOF9r6RGfsDQ4QL+pAtcBo+XDrqYLAHRpBUwRVYUyenOFs7YrT643Kt8b8vYKASn3EKk
	 qukg4RmalxLab8365PygROWfCPXnLtnC7QRkqqI6pd3Nck1xR7hCpwoMxrUNynZIlwWEZ
	 GoELs6hD2WVUY3aBN+1oWcZdwDrX9EsJWAzXPdUXqxVUfiC276CbY7JLuNXdGsTBE9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287627;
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
	bh=vQNpw+f4ZpYudH2a7dDD/aDVH3Pk26V5JWt2KAIWLvM=;
	b=WeADeUsUlPvPvxANCuqUENsIOLh7pWcdB7s199RGilFtkAle759B61nrScwYAgg0ZHdH
	 tkcJExhn2M0nMneZOS4gLKeE4ZbehcZ1c1NTert6BBA3ha6dqo1gtKC0mYSGhsFGjBDui
	 ODTC/rcdaD7hCIWuIajGfXL7VpAFBuKqc8zAZw6GFS7TnLn6UHnLdoHoRq0qKhA7eAkZU
	 s9l3buCYbIanChKghFNfrtD07e7inXfOJEnLaJZQIbEF7WMoQJu1jghAWEj5rGLI0I7YK
	 e9Bw0f6LacMpKzWBbFOWqMUT7rYPAigs2pMi+1wpixmI4kUM5shUTVjo7dD9NkZdl+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dBHGPd+2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013018.outbound.protection.outlook.com [40.107.162.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5C8606A31D;
	Mon, 14 Dec 2026 22:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dBHGPd+2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HaOV/SPmoSxguHXDuOQE8tWFl3gjVTBRnfc1RV/xoBgwlHv0i80M0xZiPGbQRjITnz6F6/j/fKMQ8Nr9OR/fwvXCl34eSo7p5f8QGQ0kh4TPSSZuSLKvSErbw7vntg5aWJFhUp7bNxigSj36ZbCbPCePx4XeCvHNrTnrYEVQLHvIbH7mGNn8hQnX5EZ/QO0lM4wnQSvgafAy7fqadfm89OJQRepumMj3tc5V0zkioJDs6w4ok+JlqCPauEIIX+eWgPfyoFleK4+6Ec2gCwJll3UJgkKFFo/bN7TfCgvYS+wVIyOqqN/mZ+M3ciKwhFJ1aL1UYhdT76CcYDQELuxAaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vQNpw+f4ZpYudH2a7dDD/aDVH3Pk26V5JWt2KAIWLvM=;
 b=QMObVWWz9sruIWnqfb7NLaaQ8PyMBq7kEWSFGihLLtsHuB/CS4o6+RQ0+1vI59AiphbCfyUVZOa5fhOukpwt4biQsZjBxnh5EBXEH/yp4cPus5etjRwLxTtj1okKNNo9KvW2rHpv57PDSIvSyWq3u8BPoggRr3BOCgv8FZn1QM/VXRrxutNVxCDyBbLZ+EPVHC51F5mZ6HPbXfL9X0KU9s+DXNIsxt+o6l1YEiwhLxQLthdx8/frUAvwlBLo0UMqVT7gDNeR+GToZ6NPwt296zyhitpGcQdLAXmYkN1QKbr3sK0NUF4hvUD5N7NvOde4xvIotlOctUypROjMVhFSEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vQNpw+f4ZpYudH2a7dDD/aDVH3Pk26V5JWt2KAIWLvM=;
 b=dBHGPd+2O6CmlajK6U1WbTdkdIU/XLL2Fbh/B4EdLD+u6BLcicsvB5KX+t0nzC3jAcl8tArTuO8ytqMdN82lQ2xOfb9vDF5z2ToR0eyviPAV6C0i5YinnqTJNQ8Nu9puF6plmbz7uwacGXORoF4LwWF9TkKpvcabzTPSLOo6A2MAxFomdyRgIoduxKO5nTsk7AXfqfFsajHXPzvg0yZajz0qn6zcrTwzcwjx4/GIQav5q/DA2iZ3TSz5HxJkXMbtBfMgksI6eajhEI+5kOxm6xdNdaiOIKPTD1SFW6TqVxA8qbaWWKzPdwCPJ4rdMnkDn3KSuEglu4oQkg7JCvG/xg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB10128.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 22:33:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 22:33:40 +0000
Date: Mon, 14 Dec 2026 17:33:34 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>, dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 2/3] mtd: nand: qpic: use the bam_dma control-word
 preparation flag
Message-ID: <ayBuvoWqLtbn5_F8@lizhi-Precision-Tower-5810>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
 <20261211-qcom-bam-dma-immediate-v3-2-16e37f15a672@mainlining.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-2-16e37f15a672@mainlining.org>
X-ClientProxiedBy: CPH0EPF000005E5.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::63b) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB10128:EE_
X-MS-PublicTrafficType: Email
client-request-id: d6d8ad59-1796-4dbf-9217-cafa3522fb3e
request-id: a3c1543e-dd66-45b7-96ed-08df5a324d45
X-MS-Office365-Filtering-Correlation-Id: a3c1543e-dd66-45b7-96ed-08df5a324d45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	MWbtgGGCjXiqxkc89V/07Eix2K4K8yw054t96Ap5JRCw4P0KIBwJpn/cbatt7HFt0izr5l6c+PIx/1Mxcpn0khEW5eKkLM5R6yS34c0cUfam9FyGIW0nI8IdwmuLq5frhZbqnbE0CTliM/vdjXxQgkdLvL3pxb//1DHpThB3Xk1OcUZ6ArjKnxpxnqTGi5d8gN+2btJy+iZpBo0Z+Md0iSMEo9aAROLr4pusqJU26n94BvFPOV3pdMPiFwtOyGdZA0y1zvZ82cFrOznydS8uA1a2NPUHnozne5hrij0L2fjyDZbZxykGIhj4gm5PluvwjuPoba/RmpepTHnSxNX6V/awlhuT56lyvwdmpYXKZKXnpa8GlO6FMRRjmklequ8YdKEkk1qNVulV7EW8KnJo8tdLM0Nr5g6AYJvq/T45EOog9bsFzcd6TUlj38xplEdZjkyDvsciooNbNr7qsY45cbQ+JSWwvd+WQ/Rby2RQZqp3UEFwmJn3VGJAssSeBCM13WQa/1PX1sljO42w45/ZD2ZsQ18LssnBBcyRkMveY3X8QWb1ih6fz2sMDWJ4ZW5ZtwE3jiW+Q33PQElX/b3aevO8hs6egHfdMBXq94EkTkDRUtV/2lwbiTRF0VRfKE69EINqmlJoF+O0kl8c+daSdv8pxMDm85onDGf3SLMe9WQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+tgeMrp5NrY3AJeb4COPbTBb3/F4hCMiFN/rnpaOEgM+Xf47gzG6j/GPtLKa?=
 =?us-ascii?Q?3Fl1CntcVElkasZFagObuaLoTbVuDcJkYJOIRAZIbDnPGgfF4xwDuxMHr8EN?=
 =?us-ascii?Q?WxcP4Zu1iRdvcwZrxT/iDA5TTP7u69m71QU5R5tD54qupfh39JPUWUsP/DgV?=
 =?us-ascii?Q?Qr++3imPNuCUhPQ5GuccNO8ehNipkKy7nm8b+l+dFK++IlT/ueDO7zV46q4Q?=
 =?us-ascii?Q?fLrXHmsyz3SsEFuGxKM8I2w7+1P7Kua2sjd6/gdJ913+pKSF78AiwskIlVAE?=
 =?us-ascii?Q?7up6xJkCoEwd6vRkqXj2whEFpsp/DAtAGfGSfxSPMVpxAzQZJ3hi/J/hakLg?=
 =?us-ascii?Q?Vd8pbMC6IR+jKR8PTN+Foh+SvMM8C+fky79XSFZ3VNB/4hOvWhBdrmIsJ4o3?=
 =?us-ascii?Q?VI8mncnY6wiAWe0VT9Rmos52oF6IKoBD916+1K7nPL/IuhwSt7ozv/gW0m9o?=
 =?us-ascii?Q?xEsYyj6ERZzwFQWlqSRCRXCKzBw0HWvJoXrqVzF6356yf9Jfuyp1zcNeEo9b?=
 =?us-ascii?Q?07k3ZUnbeiYHuv0SOAtHgkSAHwtziQab+dtEon6tyIZZ5WNzaF1Ez3pXQu4K?=
 =?us-ascii?Q?uRZYi5wodQ97BMOfKQ6hlGOPSPNHTFn58a+ac4kWvvCMWp/+/eHx/nReMLss?=
 =?us-ascii?Q?VfIJlbQxcquzdawsVyP9YtcYp2XV/jrw8Y4/HdynKytpM+52TZNg4V4Gi7wK?=
 =?us-ascii?Q?YE9+7QqimGHijcu+aXTV0rJy/zk26AsXQOLgiDE90fweMzMu8JMYmsixLG4d?=
 =?us-ascii?Q?T+jrpdqlSUCTE/VdzTM0S3TRDBBxhcdq+05OICeXjM2kvKYofsfvpbas3gn/?=
 =?us-ascii?Q?5LNh+EZ/hKS2mqmwQS4m1vr9BskzJkkDYKJlu4jMce+KzglagQuEG95y/FlN?=
 =?us-ascii?Q?s7KXl13n3xQdLrwis2l7RmFbHPw1rHUxz+JH3yMr4RiZ63T9hU/e7BOTM/EJ?=
 =?us-ascii?Q?Sy0vp0zbBSRPRANqUPyOhb6dJCt2HNGl7IBEo0cMhOoJUnR0JRLrVCLMUTTR?=
 =?us-ascii?Q?HU9yH/g/ZUMdvQuUKtFTRmdUHtC0ctJaZCcKjHRUbR3TEQQ6szpcS2GEFKn7?=
 =?us-ascii?Q?ludeq0736qYgm5x+E1JcFWLeWOw3ZG/728rO47ZcNRMr75AByNJCQPLv+Qn9?=
 =?us-ascii?Q?0USWkK/QVRXwHzeldtPhxQ+KCxfNTJV4PG91P9V/eaumtrfCRVuLBU8oR3MR?=
 =?us-ascii?Q?XOhoNra9CKzdgBMhzQa/N8ww6E9t6h8xHW68x+8oPCyO8/mAgcRioRTA+FUo?=
 =?us-ascii?Q?Zm9bpQcqATyP85ZMJ2x8Bgfwzjx4ApvwTEIkal7bTYGxYdaCeC6hU2DX4cCh?=
 =?us-ascii?Q?4Qp5iYa8J2BGD7neRVkJ5qrhhhFaD1sakJsqiLplybVAY75kS42uvQO7CN9T?=
 =?us-ascii?Q?AWwjWrgMnEJcr1uf8u/uuvY9JqO36nyHJrnUWFcsWI28XN8U8VQksuy9VGrR?=
 =?us-ascii?Q?zBigNOrX7R8ufOVZuLOwLw01pWLM0HCzWTe5lp3pZb8/nVCFceQtMrNCowrW?=
 =?us-ascii?Q?3O+Ks/upQf0tI4OzKzzAnERgNvWQ5Db+udwftyxIAj9qTbAA8SWBNIyAwaGZ?=
 =?us-ascii?Q?OSNDXlqu/smdzOzhX/8FJU1AHGIK9m8FSwLMCYtg/llMiuyBDhpMXRe81m7t?=
 =?us-ascii?Q?QWEaaa35gULGLaTrj8DgsxtXsFlBajXzcfkgIuhxSHc7nsGuG/i6QRVLMNsw?=
 =?us-ascii?Q?uRf19QkC7IGG+YkV5sGakFGOQCfslbz72PS+01MhnorTMhWfuXTsOIID6d1e?=
 =?us-ascii?Q?PToKg2YPqcFxsHrUXKQfC3HikBUquS02Hc1z34xmVQqd/+MeaHDR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3c1543e-dd66-45b7-96ed-08df5a324d45
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:33:40.1697
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5k6QAHmEyO+5ghOW6fvK9bluTOYFD04kcILzJnwsT4NmDsRxTPQQyiFl2DAukrVnuQ0/4RoQU+fmGyK4DR8g4UWcLuSHdjU6pkbkrhfx2Fqt35CqsYg0jRjXX6MIF+lM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10128

On Fri, Dec 11, 2026 at 12:13:07AM +0300, Nickolay Goppen wrote:
> Switch the qpic NAND driver from the generic DMA_PREP_CMD flag to
> BAM_DMA_PREP_CMD, the driver-private flag bam_dma defines for its
> control words.  The flag is passed through dmaengine_prep_slave_sg()
> unchanged and is interpreted by the bam_dma driver only.
>
> No functional change.
>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/mtd/nand/qpic_common.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
> index e97043b866d2..c7f02fbc6bfa 100644
> --- a/drivers/mtd/nand/qpic_common.c
> +++ b/drivers/mtd/nand/qpic_common.c
> @@ -279,7 +279,7 @@ int qcom_prep_bam_dma_desc_cmd(struct qcom_nand_controller *nandc, bool read,
>
>  		if (flags & NAND_BAM_NWD) {
>  			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
> -							  DMA_PREP_FENCE | DMA_PREP_CMD);
> +							  DMA_PREP_FENCE | BAM_DMA_PREP_CMD);
>  			if (ret)
>  				return ret;
>  		}
> @@ -574,7 +574,7 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
>
>  		if (bam_txn->cmd_sgl_pos > bam_txn->cmd_sgl_start) {
>  			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
> -							  DMA_PREP_CMD);
> +							  BAM_DMA_PREP_CMD);
>  			if (ret)
>  				goto err_unmap_free_desc;
>  		}
>
> --
> 2.56.1
>
