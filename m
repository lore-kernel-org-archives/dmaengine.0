Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155980;
	b=Vi/pPQZ/SWY2VPTKh4obOYjJeYtbS1upJ7bELxmyxhRZBKZrmfY7OEBrjtKEJERn+3gz
	 hfD2Wdp2DIm1Z5fKcdLUnV4iplYPYJ9cUfTh9mx5Xn1kEcS3/7Agob7WLF4a3mxuzQJdI
	 BZktV6CxmQdhCTwbe5ifUdghPWidVPCaWCp01kObrhOsPhDaH4mbwSQH9aTvYhY4NLE6Q
	 LmHTOkDBzEza45/Y6LOJAaDdJ6Zc1Ev8SCQj5DbwuT1EMdGwtpmkzEqpG+uPd1WxOzvUe
	 kOWhkJD5NgqjHFMFpoNFI5g8xm4EPGk0dDOw3PzHAyL6NTinLAWwTIROdrTRNSKBA4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155980;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EcTJD0fAXNfi5s2kBrI6PWclxcQ2kmM72ZL0ab32F0w=;
	b=1Y6Oe6Q215BaWUu9C6lAI+pd5zFHzO0wuEqi0lhKyqZwjZCDShtKaCY+AwDuBBP5xq/D
	 xr+Px6te7oqT3nWsNhwji4jXzPLRxPwtb/ZkTLh8FlsuBI4JFCIMskHILReKjl2g3TTbb
	 4SysbfbMmHXgK0tLmy4eLUlHrSNtKwN2nNcstAZ3U8o427dMjs3fHttLWT0y4uH6obmWp
	 yqJXhI96VoDivFf+aU9peKefHN6c6I8MCrA+K2nU5a2VLwIEAQcxH9SnmYsTRlX8tqKNW
	 VbsiSM/2KPy5OfTxluAmQ7tLNXYQI39kDsACmQGCsHjQ0/3gQZfNtKtMOgRc2HQthww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wAMXZlAq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.51
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011051.outbound.protection.outlook.com [40.107.130.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E8F606A31A
	for <dmaengine@vger.kernel.org>; Tue,  1 Dec 2026 20:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wAMXZlAq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pjcY7lSUw+Y8RepEaIZ5Guq+mHHok3TC/Lje4+zRl33++FOc6rF782kvbsQtXSSfwo8lr9HFT+lW60A2D3/mh9KHD4Ribz/OsEWXnZX9eoXZutxvgSPhaT6RC+QVxD4PX7Lz2leF8R3szmjX0sAQoZ2UPY/p6PjMnmfkpiOcHFuXXwbFIQ/dBmbobC7D5mJ9sQwdbm2E/nSvJqqY58Opx8I4bPWgzci0n5h6KUa/t/xgTColRRTmZJKL+WZ/u7YvnVqAg5DVE1AXLXp4IuGpl03rNPAjqtVbFcEGGFik6mSEZlxSHzhnjAI3yII1AmMvoZ4M+gkAt61W4/IySqBWYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EcTJD0fAXNfi5s2kBrI6PWclxcQ2kmM72ZL0ab32F0w=;
 b=pE6MDspa0uLKL25g5FLgZhJefXxyCbOzE6l97wZ5sB/nFR/xEr8ZUPPDW8lm1S0jYdDkY13VMAJGzg7Uk+QP9WV2HgWc8Mg1YeujqTwrHp6vW6ovGGI2jzCEJQ7fgwUahYMZpdvmZoomgrFMqxDWUlB1iOeoJaZNdfZntpdodM7Vv6Q6mVjlgVF/859jCgiiiM8wW5j2yQjnSttu1ld6b8qaqgeBIIIyYQSobHOSDYxqVeQmuhSvyNWCD4Oc4DgMltCIBiwfTd8ONWj3UbRWMKZ8z/YQl0vlycpL58Z5ga/YY9LRx4bPvUSTYBYYKYGtpzXM3etQygpSjPFdBeGw+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EcTJD0fAXNfi5s2kBrI6PWclxcQ2kmM72ZL0ab32F0w=;
 b=wAMXZlAq28D16L9hn+m2227RpUTdMD8qhll0dvJvkoT1OKnIoxekN85j/NKaAhSW+Tn/HxQY6x83dHN3kw5I5gEcYUoOXV2pjzbw1QznHHhUtiCTpBTFZFWWw/0OACZ/VYOjHkpzkbX0Q22NDScqZ9j/FQaklMHi4y0kagu4nSzXTMvMyYbwULw67FRKpkXZ3Uy5MmZeKs2b8VKymVgAF2U3OtOJYAZx+8Lai8sssN0EJhFXi/kbx0P7ZUnsOGkSdnpkSNwiExZ+33EZ9uH8Vz91Wt9wigaMENYLkX8AS2xZQtHo2yyibcNT2gbw9cqCro+TRQIzHC2hHTrsVFxfcw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10555.eurprd04.prod.outlook.com (2603:10a6:102:48d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:12:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:12:55 +0000
Date: Tue, 1 Dec 2026 15:12:48 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: dmaengine@vger.kernel.org, Frank.Li@kernel.org, vkoul@kernel.org,
	syzbot+79a6b3f7a8df01f58774@syzkaller.appspotmail.com
Subject: Re: [PATCH] dmaengine: ioat: reject a non-memory BAR 0 in probe
Message-ID: <aw8qQAW3nE6s7Qv0@lizhi-Precision-Tower-5810>
References: <20261130162425.4155575-1-dave.jiang@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130162425.4155575-1-dave.jiang@intel.com>
X-ClientProxiedBy: PH8PR02CA0023.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10555:EE_
X-MS-Office365-Filtering-Correlation-Id: 011e311a-cf3b-45f8-a62c-08df4fe77c51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|22082099003|18002099003|3023799007|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nP1NR9aa2yL+cJ/DV9yZIm/aDv6xALwkKnPSvzkGpYrAwPzZwwP9awWBBzFLD4ivHQtPxgol46zOc5itjEb9sPcw8mvtPG6ACeP1Hd3BWsjvsMelQh+DFIpNuI+k0oADajpziQZCvDuF60TcjQPwz2pEmXHwjkoNrKMCU1L0EYwMuUFCOL7KnQ/QJrDNdN5GJ4RPR+t/GV4iJQwSTcx9jfDInBDS7V9hVqkFUJBafXtxA7LKc+10ymxvjlon9iyQBmgDMMhXB5VtnONRthSEjCuefA7EVkLrW6LnrBYxh1Vvy1lgO1sBCpl3i+HeQg2ZlxMqqUpoXaY2CRVITaXk67naxBLQ6b1wpLqtKmguoXyyZGlNp5a/zE0IQmDhoJizBOAO1URlsS9uagC74ClXX5BwyhFW5AZ9GxVfyDzW5vTk9PEA21UcTug4sojIaTfxZx9A6b9eO0ssTFQyDnDMPaZ/wD9sWRN2rJloRvkA6FSRGgrScKY9R67fAtst/nA4mRPzQeWZY8uGXRKpJorjsQ7bmjOVZmGm6AMAGBJ0yundvpu8ch4SnQFgOKTz8BAqWCl1iilhUKbsolQdOeAcVkBXATbgauJDXxIGvIZiNzk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(22082099003)(18002099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JlbUrADIpQNZGmJ7YyKm77E2r7ASsIY5aW6Jt3USlC+lFcJy9qOiydh+etcE?=
 =?us-ascii?Q?Y9zU26bCgfqVUlG5Avcd23Q8QxHYKdzVsZlMt6+UdL8RiVext/hdijP4p1hP?=
 =?us-ascii?Q?6SrpOeUnHVBDVis61SRNLQX6x3ZGUWgstZaPHN0HnATzqvSXYXyP+e+j91Am?=
 =?us-ascii?Q?KoOd3s59ImwAcXaWzXH6V05BTZ62513zIKhZQgp4cbLiR3r/dvCX3Ti0tUGp?=
 =?us-ascii?Q?VITUqH13AaHqLuNq3Jan1o9sJx9+tA5ix1NWAHUa3lGqNFtheotSnToMSP4h?=
 =?us-ascii?Q?VgAIpyn35ViEHWbfse53pK+UuG+e6F+WctBfYQmZUeOmJSdD0Bq4cS6XShM6?=
 =?us-ascii?Q?CQBEfNIZN9SDlaVHn6/APACS2tRgKSRS0VT3btlp5f5wkPTs5FVF48Kdcvwq?=
 =?us-ascii?Q?kgJZ60iTtvaAAgcopT8EJEZGKG56gJlFc+nVgNzTKprbW/gMRc+gRq4BL29E?=
 =?us-ascii?Q?F35sAri9GpTGCMqVOm/Uwubb3IaJCPtGUWBS/NGgib6XVV1kFhCyLeqkDlZe?=
 =?us-ascii?Q?7NVhZOWYLqOr+iLkKpzGF15fTykyLsrigFweCiUAJwYEr4GA2CBXfG1tN9rk?=
 =?us-ascii?Q?hlGebu8DrllquPcUWao/ERoIu92PqSCYbxsF1d9vxG1PznnQsAfeUQw2KJgf?=
 =?us-ascii?Q?JiMHkwCLKPTZvbeuQ7P6jWdHgFFeV0BMaR5bWUArt6TyEMRoFipvUQRUXxAI?=
 =?us-ascii?Q?2lUHD02q8OwWnmfgQJBX69LehkVAzsxBSXe1NHbSKF5pNcd3yR1Ah92BQ8Nc?=
 =?us-ascii?Q?1d9f/6QYV+H7zhwODkMxPCgt4fX5hkL69JsJq+HqV1ZY4TwaZoY4J2q2VqTx?=
 =?us-ascii?Q?Q4Wn6JLvQx1LCFwpZASzCJ58NKbtC9J2gUNGlSkMN/PGjUCCxiuzBwQ8s7dS?=
 =?us-ascii?Q?ZNohfJnhIn/aJgpfUqoCAFfIS2VfaaVUhiaDzVkI4lQFOVqPfOyody5+xmU5?=
 =?us-ascii?Q?A5JVFEXQ8EYaBrT/sC0OXgFxE+pWzl8tFpfJLF5W8ZWPjftFrkDCrVuE4irB?=
 =?us-ascii?Q?jJOuOW+dWzbPBa11JmKrgN1U7S3y5WsCOTi4nyhrjwzPXrriBv960LAsBYQ6?=
 =?us-ascii?Q?lHnJ0hfMI6cDdTyPr1+YxLlHDXesG69PFaBLKxxAwCZIRJI9eYc9IzwPj0O/?=
 =?us-ascii?Q?BOT7Dnne/nfetcM5Fm3Vh0rfN1cVM38JRndBl67G9EjdrNEgr/z3wlG8k1tW?=
 =?us-ascii?Q?jJ8Kekfi6UI9ClJ5BCP/yXhJNSqLdVlEuAeFK/ArF8Ad3o3+Wx1SDWFJnJ0D?=
 =?us-ascii?Q?+IqCeTmvu71+ijPZidCGC48sjVk3PSw+wlBohkI9SfXGn4xfXFSsq/nhlt+J?=
 =?us-ascii?Q?0S1FH7tEh97PAZ17Nk0vzS1W6BV4E7h/z5DDqLkrhZeZaLiFePyJfUEzPAvS?=
 =?us-ascii?Q?WnkqQYomnkWzlnhr0NfdU9AlqmMg7BY6s7yMd+Y+ZLa+ZikRNF3FQjB+q/hB?=
 =?us-ascii?Q?tFytajT+p3+o7LOyeSt84ThBoFt3ittBC8pUBo2Fy1W05pOES8oG7jozUe+S?=
 =?us-ascii?Q?kTsTrI29i4h0pwLSN3E1IbqO77TD33141OYBxPL2Pa0eQs8AoinNwGOlVW0N?=
 =?us-ascii?Q?utDFfKwhCeAFWe9fi7iRTF5Z7JsJhzvj6OU05ElxztJbphKfD0lDmiNzC1qA?=
 =?us-ascii?Q?O9OLQSD15To/yYWsJ1A4FtEe6tBvllhQnogXZoa9EcsTg1o2yaZJge1ry2io?=
 =?us-ascii?Q?YhJL9XdxFwaec1t7T6EL4xYA/JsWvZdUL2iYam01JFWnKM6XHOXdptjD5B6e?=
 =?us-ascii?Q?jpKldl4v1BLp+Pw7YYlOhuLJFnJ8XFsfG1Eg7aoP+PO4LmLJBDir?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 011e311a-cf3b-45f8-a62c-08df4fe77c51
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:12:55.2314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e2feUKmc3xX1wUBCh7Jyzt+FVKi7iAcTWhsXhdIGnzTXVfZder7sRQ4mZp61aZUFvvlOFo6rDW4rU8YP8Vo5M+cBkTCWMmyYcL6kpPHs0k0cegCo81yjIw/6DtCqMbTp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10555

On Mon, Nov 30, 2026 at 09:24:25AM -0700, Dave Jiang wrote:
> ioat_pci_probe() reads the version register from BAR 0 with readb().
> If the device's BAR 0 is an I/O port BAR, pci_iomap() returns a port
> cookie rather than an MMIO address, and readb() faults on it.
>
> Normal ID matching never binds such a device, but driver_override
> can. Return -ENODEV if BAR 0 is not a memory BAR.
>
> Reported-by: syzbot+79a6b3f7a8df01f58774@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=79a6b3f7a8df01f58774
> Signed-off-by: Dave Jiang <dave.jiang@intel.com>
>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> It's a defensive measure more than anything. Reproduced by forcing the
> ioatdma driver onto a different PCI device. Will not add a Fixes tag.
> ---
>  drivers/dma/ioat/init.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
> index a57024c4b066..48b855d5deff 100644
> --- a/drivers/dma/ioat/init.c
> +++ b/drivers/dma/ioat/init.c
> @@ -1355,6 +1355,9 @@ static int ioat_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  	if (err)
>  		return err;
>
> +	if (!(pci_resource_flags(pdev, IOAT_MMIO_BAR) & IORESOURCE_MEM))
> +		return -ENODEV;
> +
>  	err = pcim_iomap_regions(pdev, 1 << IOAT_MMIO_BAR, DRV_NAME);
>  	if (err)
>  		return err;
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.54.0
>
