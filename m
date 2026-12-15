Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367361;
	b=flCo9tnd+9twI9Hmnc1t0ofLAIVH+JmYCJ4VG2uz30Xz5WKMwbZNi4uNKn4m2AB25ImM
	 9FVwbJD3XoERMoLPlZFSakk6urfipMe2zysfadGpNHo3alBprUhVgdZ2yISf2for0wxBN
	 Bm6lgtRSr7Rz9X5bGqR+/H7VHWCu2YMxQDHc+JxCN2G25wNIAf2dplI9c3eYnP1KL2lo8
	 ioyhJQhd1zK5utPJq+ErNoR+f/NgeZLQc1P/yrbCe3PeWmDmUje49V3LwgnozDezB8HpT
	 HjPA6fPLWKaPZosIxWBcduTBk0R290P0PYi04Dcqr7day9070y57zLktzEfV743Lyxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367361;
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
	bh=8FYLp9h2/cJuQZociiS+ElB9Rb7V0p78ciXddYr93xo=;
	b=I1DZaBOls+Z+CrkJpcbLuSo66C9RqSwycE/LwfSaXuSTB8LF6A8jVSDaOI2QaXkicgLJ
	 /mEV9hQyLrCdGxMw9/N2myt43Wf+Ll+4zniFEQiUWyYMb4z2QHxHb14NDVcDPt8Fz0OGm
	 ZUOAQFo7norbrcjqPb0M4IxcS5xJud906rI+iWWAYBYqwc+qaEjq+LNRjGYWoTJkRmPCF
	 +L3JNfHurCsuxyxkRFQcEqduhDKGwRDiJULM6Foe+MlzXdfs6wwcr5bn/kYTEksUYSXbg
	 jnryP9G0P4OcQAH1KKyHKVezPBLEGrEDALgYM6zJthYzduTZQpnP/l3EmsS2ElS5Elg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=biiIWIkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.40
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011040.outbound.protection.outlook.com [40.107.130.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31C1606A31D;
	Tue, 15 Dec 2026 20:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=biiIWIkD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cg1EPqBsFd9q1fFj+n/s+mwxLTJKt1Vz3XkqDLimfBdQcaP7fD0f/s4zwQDIh49gihTDGzPDnpLELS2gIjTWQ69iiOrRw669kr0BMtPuFg07ndzVra6W7wf5L51WzjeKlBKLq0oX38ngwAhWJ6CCmkcuY0ApGObmi4Y+4U2xhvpP+BtsjXdKDZon1eD2p1fRwoITLsU6pvpWI6zlFUusueLgemwZxmdY45B7Wc5rOXmi4/VwzwQVCMr7paRuMFG0QSWpsEfgVNBGzyL/+z20P0nPWkTw1ZmYKFCVuy3IicE38gRkKADWpdAaXuqA01s9akkbsDlr/pZo+N+PSSN+Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8FYLp9h2/cJuQZociiS+ElB9Rb7V0p78ciXddYr93xo=;
 b=i5QWPxWh+GUh8KUAGVgIcY3dN9cDcGSsCnwaJyorzvXilepDONNh9iOYD5Ld9lmTlXltlEYkMHHD7RvhX4xk06t3TRqn2FfhWHsUmNmGm2gYy5HYEH/n+Nf8pR+Civ48XzKfk0j9Ax70vNgBVxevHLkI248R3mIrQ4Nq7lazEBuZbLbjVs4JlfOZ2/9whc4lYx80AL4nKuaAE1A6L1rH9B7rOz/3qZu1h0MciKeyf2VOH+gT9lZKhcNpl9vxaTpX+tKCZSH1B/ppHwaui2ZAOHhiVj4eAqeUuHi/fQ3lz11YpsfFCp3N7r0QREwrVxi2Rphdi/UHRqozNxGekBYcUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8FYLp9h2/cJuQZociiS+ElB9Rb7V0p78ciXddYr93xo=;
 b=biiIWIkDtODZLrl986NaKYGN5C6Qr8GVpCH76stoc5F2Z+rNHi/DnLOMn5cJ76ogfMt77eq2NdCtYQC8vX5gpbHOyjCyBPCgUcYYQ+Tb9f8OujV7OFLHVcY0WqxfxZsuIjxwqPG3HCexEpkvRi0HOcHgDqrMspaj0WIGtUFRN0q9qEDrzj70okXaf9bQfemkd2fEtSpfD4nHGahu9//SeMZsug8gL3asHgiPuABSMR8Kd/xqTmKGQm5y4wDDO9RCDBM2nM7nw8PYd9OkuJLgnUPJ+w8FKRWPSV/O8CS2vydiQikU/rYScvuzL2bGkDJFR+mriyZrZhVF6pSWJcVUvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB11622.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:42:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:42:37 +0000
Date: Tue, 15 Dec 2026 15:42:29 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] dmaengine: idxd: Initialize the WQ XArray before
 the WQ can be released
Message-ID: <ayGmNfgTh2VIPy17@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-6-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-6-25a4691dfb9e@intel.com>
X-ClientProxiedBy: PH7PR17CA0043.namprd17.prod.outlook.com
 (2603:10b6:510:323::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB11622:EE_
X-MS-PublicTrafficType: Email
client-request-id: ab463427-4913-4726-89c5-716bc26280d3
request-id: 2a54e9ef-59a3-4cf3-7674-08df5aebf439
X-MS-Office365-Filtering-Correlation-Id: 2a54e9ef-59a3-4cf3-7674-08df5aebf439
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|261102123227099003|10067099003|56012099006|261021135927099003|261021121427099003|261022075727099003|261021123027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	einFtViTf7SqeV7cbLirWY7+gp08eRAG38jOuUNfsYwsFrsUse6jV4huTGhxjZvURS615E/yjzpG24GQj68cmS1/0UCbTAVSKFOLSavMBioR5RWt9biq4YTK1lnBJ/Tj162P0dYd25oxzDbvdo8bfpmLXCvLGEK96mKR12Yi3E9rr1FHhyua0LiLt6s8pNe0GnoYTLWn/C0upoVUP8tTCe2gDJF3199Bsn1YrJ2ptx3rvj0bo5lZIAegJaXFGiwbyTKIkTUQCe5sa31JMjW4jYnW2QEtZ4xFo4+OUaX9CkLgh1vMM4weUkBaW9e5JDYZi3NBu0AUWhLFcimQoGkJOGwbwMDvcJTgg0yv0uoA1J1z6WlhnTCtswmXTZGSrZfKG1DOjCayEQLYQ0NrFYz8q/ffRF82ajFxZfc2DxI21xJE+FFP17Doyi28woiC1oBYJSzcrjH9se0QrrUvzolO46pEs+u1lBdow7G20xQuJ2Lqiz5fHn7UVPp63JCsIbg5TvCIyj5M/Ju/CYxrOBmuDSMCw6wFPOsf0YVlrGm4mFOAITizpMOkpf8WlwNIK//ccs3AuIX1p+MREz5qAe6erUpocLhGuLLttLStyMX2b2G8Uagd3oY2t+hMCJQjPMFaFMGwTIH7WaXpfpqzfIYzJHdNR5oR1+uoqh0++kuzE58=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(261102123227099003)(10067099003)(56012099006)(261021135927099003)(261021121427099003)(261022075727099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W2G4QOr0aCUwYvzf+i15/eLm1u4OPE9mdenvAmvpuZX2pfanbXCMzwGydRrD?=
 =?us-ascii?Q?nuGT2VycD2R75PR7dpOL5ZKlefg/ZMeuqAqjoyxAXJ4eVuWiX0GmUcE31MSS?=
 =?us-ascii?Q?4mcJ7L1iDGBk+8wT9uLnr1gSjIa64/ubuKOaKD9HM0leGJlrhi239o/9fU8Q?=
 =?us-ascii?Q?uI/j+DYH5Sonv1Oqg9KIYxYij3o3oSFDXZYPM1H0oDzSBP/S1Uq/diVyFJX7?=
 =?us-ascii?Q?YFR32nGNcyrEU0e6+DbeCpH7PI/FdqjV7erbnS2vkM84u+7UmtJvmlgF1B1i?=
 =?us-ascii?Q?Eb56aw36+dgFw8pKSE4OXoPgVvhMw1A+B3x0tgVl13U/2sLzvIb2QiMaa9VK?=
 =?us-ascii?Q?byU1L6GYocU8OSkDbOTqY2TLUD5CFSrQkYElOcT5fBcrKMpTkCJaZrEw3XZi?=
 =?us-ascii?Q?Y66tIUMsNLKY5kYM0r4erwWKNqXVWpWkW7c2NddsRHv2KGdXDEa44RZifrJy?=
 =?us-ascii?Q?I53iwKypKGbudw0nG2yt8NlKA/fUjk3hRxEfCck3AKvkgzt1soCHKvpkCcRv?=
 =?us-ascii?Q?z0f9CQYa1vlHhWjdsRQvzWRGQZ5N6One9olYWwcWYbTVa2rhwmQk0CXMQZ8B?=
 =?us-ascii?Q?mIBViN/ry7ynfs/T357FemgSu9WejVoUTSucQ8uWFNeft+dcywF6dXMp44GJ?=
 =?us-ascii?Q?BgrKN+ECfvcwpNYJaRMqEPOJb3WsWenhcPjbnMg+an+kFEx7uZr+WbGXhx2o?=
 =?us-ascii?Q?f8GD3CcaD4eTKfuqov7M7jVFC0vsxcoqoVZhsumdB4T1JiMOJzeyZ6S39V/n?=
 =?us-ascii?Q?bgoTEUvxIoL7mAz1UZiXtGOeOZdg9mpV3fIJRWiJU2Jpf/rtkfPjcC2P7LqT?=
 =?us-ascii?Q?P/B2gXABkMNZxkNDfkKiDdTCvojDb8UvkAUcJyGdSLY+EqkJOzmCQRQplo4+?=
 =?us-ascii?Q?sGF8xcnZYeZ8fFGyC2TkCxj6T56gKX9FCTEmjZnu9nPXHO0JvujQOTcYKvm/?=
 =?us-ascii?Q?YBKoicIVeJZSlgdvT2JrR2dbkWisqfkevQiEP32q+Nwbt07rh1vN0in+8JuL?=
 =?us-ascii?Q?Dp5wTFbGCI5TXArOLzwrXHMWeZoGuC+yZiqJZDygWb0sEDgHpWN0NLUrIYgB?=
 =?us-ascii?Q?PeHjh6JA4U7S2hGzErrbzOSuO6BOyzSQGBhm5VoNFPRDZpkTPTrbpm1ITZ1d?=
 =?us-ascii?Q?fxjiiY1z4LJRLNcdB4j8uTv8F8tqBgrtCJNwPsT4CMkAfx1pgngb5cfTaSOP?=
 =?us-ascii?Q?6hrnYkRUv3p0wQS/zIwcoXbkdM5OsQ91+eGHhIMsKFmAO5dHS/SU7oUpdW65?=
 =?us-ascii?Q?AIJ5jkwtrXSqlynSwyFPkTUMWX5y2H+55EPHArwCOQYbjzss+rmhsIni0Pnk?=
 =?us-ascii?Q?0oYaqr2zvaQpyb/ImFpiwM/uHtoZluEcVAdf1jCL60DhlkB1GlKhNPKdLP98?=
 =?us-ascii?Q?2VPsI67bQrOyEUE64qqOHDu376CW5mrJq7JBCGoWv8lhHNeCoZPV21xKmMqt?=
 =?us-ascii?Q?DUzr5Ho/YcaK+66XuMA2GTB8hFzWzduzF+KMyXunp/UvMkQzwWNSwjZSS/J3?=
 =?us-ascii?Q?5CyXdt56vqcpsdg1bwfHk1akSr9RjreFA2HaCWWujf6qlsQWW8c0cABcs6Ah?=
 =?us-ascii?Q?iiUo51dhA25XPPFjH2yxFsCHGCltgdya4ILrlIBVdMhiHv4jd/2Q/PXYFzE1?=
 =?us-ascii?Q?R/NApEID7aZ0+pG7MujM5trZwx9qsGobRMLP2UkFJ5QNrKjaUsXRfxa8D+K9?=
 =?us-ascii?Q?/kjIGxxtwF/x0KS+3X9+8moKfTgcD5tFRJFR7iIU66tQatWb9XI3yDaCFNrD?=
 =?us-ascii?Q?0XMJXsfYMMlleEHwXbJw/CiBIN54BBNWaqhLWBir1Qpok5B3rkQK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a54e9ef-59a3-4cf3-7674-08df5aebf439
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:42:37.1887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 95TQJvU6CgPePIZm1ODssh+hzmeU1t3XHMRA/P2VL+nky0Y/roJ4/FyuUcLnIkvoBC2G4FVzUMLsz4In7tfHQgeNj/FQVtmjkl291K1ji2Pyg9a/bpGYSYchgYvJOdJc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB11622

On Wed, Nov 25, 2026 at 03:49:04PM -0800, Vinicius Costa Gomes wrote:
> idxd_setup_wqs() initializes wq->upasid_xa and wq->uc_lock last. Its
> error paths call put_device() on the WQ device before that, and the
> release callback, idxd_conf_wq_release(), calls xa_destroy() on the
> uninitialized XArray.
>
> Initialize both before device_initialize().
>
> Fixes: b022f59725f0 ("dmaengine: idxd: add idxd_copy_cr() to copy user completion record during page fault handling")
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/init.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 9cfb165a1569..e5b797c0ffef 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -197,6 +197,8 @@ static int idxd_setup_wqs(struct idxd_device *idxd)
>  		conf_dev = wq_confdev(wq);
>  		wq->id = i;
>  		wq->idxd = idxd;
> +		mutex_init(&wq->uc_lock);
> +		xa_init(&wq->upasid_xa);
>  		device_initialize(conf_dev);
>  		conf_dev->parent = idxd_confdev(idxd);
>  		conf_dev->bus = &dsa_bus_type;
> @@ -231,8 +233,6 @@ static int idxd_setup_wqs(struct idxd_device *idxd)
>  			}
>  			bitmap_copy(wq->opcap_bmap, idxd->opcap_bmap, IDXD_MAX_OPCAP_BITS);
>  		}
> -		mutex_init(&wq->uc_lock);
> -		xa_init(&wq->upasid_xa);
>  		idxd->wqs[i] = wq;
>  	}
>
>
> --
> 2.56.1
>
