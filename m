Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797356854;
	b=ISMSIk8gTcThF79ec7GY7QPYW40NYUpSJ0syDpzQOPSWeouw4Kvbf96Mu4Z0g85UMyXg
	 sA/II5fM21kly+aO+oLeVGeyedOzmLjSZ2RpHqVg19Hm9eGWXf7VhivesP5T/Opv5SCde
	 Crre7Z42D5k2P9wm++nAKMxQvc1DC2jGWNBdGPY+Wte4dvtNrx9Bzbv6Da1TLx7S+LI9d
	 IT2+T1Fr4vLM2K4lOm4zh4YTmNYJVjO3QWArnyTklM3JzmB1At2bDmGjqqvNHoKgX3ANt
	 ZmwVBP+swdPl/wGQ9MCO+N9A7Kvu7XQLkOAbezAuK7YYS4DoPZczbf9wjIUHJ0n/WJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356854;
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
	bh=c9MZ9KJVRYcZ049kYFQJUXNWccFB3OHZLDmy5Ai2Sbc=;
	b=cdglH+lEj6PZovoU9pFhsY4r3i1BFTp7/dQyJimxtQjT7h5liDg7r0CA5xcf43E2jLdV
	 EnlaYv0P0Tnr0Et+av7uKx1iYaPRI5OyDrjemyyRNm+jU1DPHp5AgyaU8zSBajgSP/u5f
	 FVosE5KbqGpLB8EAtFo9pi5g6oWZDk5IqkSybxEZTi8NlVXAm/nL/mlx3kkWfBMnKd4QO
	 otdYH0MBG5+E2x7mFIoNiUJZEpezsTCtnZab24q5gKaufuAShSZJ0d7dFdu/rDJsYr1vs
	 vRyW/vqdNJ2kKe+i82NbumHHPPzG/Hmuj9cb1jj4/cWuRNgQ6AZY9Z8qxXwpC9vCSww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=udB80AT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.42
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011042.outbound.protection.outlook.com [40.107.130.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6E1606A31D;
	Tue, 15 Dec 2026 17:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=udB80AT0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=noQjP3OwDD3S4BZETxsFGZxuOt5N141yDOHFMShSkNzTZ4uj8y+6UXT+mTXyhWNjjahzUzXTqdklCwziWWSbUR+Dqjf0OUdcQ7jjTdagv12LGBbXJh5YM/5xKq16bkXOaUY3zo++/I3t/wNdiFYZMr6xN87FBG/sRwhfoMDrgr8HqgnYAFU9ck8m2y8/tSkerFym9l41i43FcXpLgcdO6vHjPfPLJC7HZnazhEPscUtDnXBhuTUZNwTGV08EIp80I1Xt0pemxRI+9sJpJuFIRPCuQ0Jp8miIvrP9PW4Pb5BKwlQwWFpQqKloW7QsL9YVifQhzNSqAubljQVC1e1PQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c9MZ9KJVRYcZ049kYFQJUXNWccFB3OHZLDmy5Ai2Sbc=;
 b=Zxa2RHjGVoD8LHIPGiZrOrR6UDZY0Ger6H0Z3FzEz8NiNNWfq6+1Q5n/wq5Y12urSsYQJtSZqUZbOe5G37hXd+ZP85Vg/Hsp45fz4ukgeTX+BewwTDZLWkFxeqYNT3Ms4ndCxxtT+ftET4LeQMDht2mqgi2zcmU0lmIoQU3nT0XlKmv0RUQEEc1YMqP96VnatFt0QxgjsCUji2KM/txhau3t/5Q4ih6p9ogfHNVljEiR8kLk+x/CAfNac/M9DFuA1UlXy2KNmZc1QGAnbqPH0GisRpZyyqgpU1tjVsZru3y68JPyr7RInUtUubRvBSw8e0eXRvdkPGN5+cllWz15aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c9MZ9KJVRYcZ049kYFQJUXNWccFB3OHZLDmy5Ai2Sbc=;
 b=udB80AT0bcRsBjMgNirRg/9uwuRzSwLaj5oKQBeZaApb7yGOE79UrKAxnma/Q4Rsog8eeN6BzggvmTExz4N/AKEiYpBdKiJpcQMG/R8AH0VW2AMQT1txJmxXtIROlTBTNgg4qEsER/z8lp+bsw636BWXLT5IxLPbo+067p+UZlHiVrOe971YaNYx74NmgMxG5E7m8dIcT6UpEyfwrCgw16yDDGTYLck+1UYYteOQFOOxggrMlWcvAkWi/keBge7L6avgM/DBt4iBbXXrpuu0VG3Ie8XoZush/U9XWJILgD8ZKZi2DoQuy9K7hLqE5jN7FruaSKXHJoqWaQIbyw6xJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8502.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 17:47:30 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:47:30 +0000
Date: Tue, 15 Dec 2026 12:47:24 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Guixiong Wei <weiguixiong@bytedance.com>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	dmaengine@vger.kernel.org, Dave Jiang <dave.jiang@intel.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org, Yi Sun <yi.sun@intel.com>
Subject: Re: [PATCH] dmaengine: idxd: Restrict DSACAP reads to DSA devices
Message-ID: <ayF9LNGfi7ni0-d6@lizhi-Precision-Tower-5810>
References: <20261119112212.92663-2-weiguixiong@bytedance.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119112212.92663-2-weiguixiong@bytedance.com>
X-ClientProxiedBy: CPH1EPF0000054C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::657) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8502:EE_
X-MS-PublicTrafficType: Email
client-request-id: c10f9db9-0df7-4a78-8a03-a88670abc111
request-id: bc53f701-a96e-4749-30c0-08df5ad37d75
X-MS-Office365-Filtering-Correlation-Id: bc53f701-a96e-4749-30c0-08df5ad37d75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2yeIHgePQBlBaH6wM/SoBEYbiqh2O3Kdhxkwa6g5jtOTZpLOr1oe80aFQmrrdeh11iK+PzDXRbRgnUTBwEcOBxmiMm3cwnKWyjiEon9AarfEBF8ltDsB8ZM94TT3L43AU6wXQZsv1gEXXFflJfc+IUlHpTGHbGjaFkRHNtYraFOA97IAtwlY31WClTt0ZakvJPpHPMtSrdlgQshlVeewpRcdmHisl94VEXC3KksmEyq/juln9pzKORycCC3RQjDZepRHqUaAc4rlAJ9bhTotxCZY5MpsIvVwg1ej85EqL+4+Qd9wZF6P31nlH7LDFN93fuLsP8sACBg0DQnY2IhMVJHUbcMZA+POZg/BPZhkKsS7NNZkdm/C0Eu3FUjV+KzWx1ZDLcvYPiUpYI742Kt1FDD+Q9dToNQ6Kkla0CSyUJGAmtIUnG7VSZlqpoBfsuj23DciBBnykGPVGQv/egNsgWvZRiRuSN0qXyaSz/+K29DeDDRZlc6wlqGioH/ZiZZjqp1L/hVf/BM/OY68lDvhy3fYRSwtpaLSkUkGlG8SD7fzp3RM26mZru2ZHKIRE1BKKNR5EoitXIlUskdd79o+ipkLVcSfR/gBQdn3kQPebZv7Du+jHBKP5labKBF4v0cY63Zlxl1oPwdmMql5N4BPcY2pg+hclJrN5i0OoNXM3aY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ohRz/wfiw7lNw9eeTjXYNRR39/4YhTuAyAe0PrAiRCJgSBnBcvI6i7HYR2JS?=
 =?us-ascii?Q?eGV6jkG8EIg+eVFWVmOWjsgm9q0rjbTf3XVrEobuuW2ALr1JrJPoGI5LXmTv?=
 =?us-ascii?Q?iqIbLimfumTLJKJaSI9umus/TGItSK0FHnqIvkWFi9o8wXZ2V2zGT0+D4Qq+?=
 =?us-ascii?Q?AcrgNTXI1mV7xsD4nhI1y2zdN6tQCifBprfHCKeUnWpSgUmBcP6f/rld7abm?=
 =?us-ascii?Q?ynX+80W0gUL7ukQ0Ppwugc985jq39PnWzCtjA5mSVEwPS20pcIWOmio/TnI8?=
 =?us-ascii?Q?fFDc8MGkHXxiPvIQlcMWQnoNInIkG/4tyAz6CCK6ccskeWlaiteWTTWEnaN6?=
 =?us-ascii?Q?uyHHm6p4c4RTDZ5QYfcAtKCvFLY+ejgjqk7811ufNQr9OAr8K0bFldeYP609?=
 =?us-ascii?Q?tBPWK7E8miw7L8xTXO7wk27FIWSI1nDbwHIGPE+Arb07kM/AuWmPJTT8UYoR?=
 =?us-ascii?Q?J5qPRFX4ckSAye5Vn04ANv7s/sv87fVcZH8NRrraYv6d9yqsqN+cphJbUxvV?=
 =?us-ascii?Q?xx9jrkL91sFLcEuDwJX7UrLmwXJnyKQzL54NwzXgqR0aopyPyUmsIcgC/cc+?=
 =?us-ascii?Q?kSFi7EZvjg62sLFCWvO1vSQMyvCNgNbFawHqKGQfSEW3GoVrIfXjU+jlHfsT?=
 =?us-ascii?Q?qe5vvzUlI3IAQrlOEkbAs3bcbx/UkxNv4RSIQI6jnhHAFubOoeIMzn/O7Eup?=
 =?us-ascii?Q?bQKXsKBeVKcmxucmAjfiHPqgH3LooQrynYXn5IsAj4BXL4FbS0kmx1bWTBJe?=
 =?us-ascii?Q?2RLyMXlZ2PlC+DRStsFyv86dsHy2TLYENNDaGDVyU88FnjuXPpHi4aD6Y51Y?=
 =?us-ascii?Q?ccgNuQ/ZPXuSkrXEnvbu6ykooOsL8Mmn3IP/QcCOAC3FIrVbA20rBayj4yB+?=
 =?us-ascii?Q?w1k80b2lrDleIF8EeyKLCR6xjYRv/wRsnde/e+NnfHgjIlpKyEy82bMliTMI?=
 =?us-ascii?Q?RxFlu3SX50d/HpzLlKah1F8LW+Wut1tEat+gaKB+ooCYqVP0kj108VrtxyqV?=
 =?us-ascii?Q?ElVjn8XChOCyBK2hocDWm9eUmsB0edtXNBkdim3OJHpmP/nZXemQku0P44KG?=
 =?us-ascii?Q?0nYbCEpP0z7BzcUhSxhQL2gyis+4MRyGYgpzi+pIKa3dewE5oqEIF3QZpJ2B?=
 =?us-ascii?Q?7GOQvGcHcHRt1ixyZyv6eUiOOytvH49Mqu39TaVaMSXKq4fpNlvaPqiDPKGF?=
 =?us-ascii?Q?wDFX6KkgYHqb5gb0OyGtZaewBHrJ0utD6C2GLxTi754C28LRF/8WmhKwFsRI?=
 =?us-ascii?Q?h79XBejxzgoDaDUzETzxRWJeepmRCKjt7+eksGzVCRAhdX4YtMZadrwBi3aF?=
 =?us-ascii?Q?w3ARTZMF6UjquUESdMXvb3ov5L87XF6mur22D0NGZ5B/EJJt4MZ1WcLQ/IYy?=
 =?us-ascii?Q?2EU4sIQZYDFXl6QZe9iwdeC4woGRqq+l79+oYkXQaerZzv16ytZXJXP6o9QS?=
 =?us-ascii?Q?928I+kqwRxv234zrBnEm9UxeoULv70viuv+pJl2HJyBbKnjiVtc0hK1K/INx?=
 =?us-ascii?Q?+Md5G9r0LNZf4PIZYtZV7KzJnl6Q693Qj8D0OgyA8UXk5RBVIQsoZiTX5mvr?=
 =?us-ascii?Q?l81qRMC/ApB0dCJQ2A/eg0TA01lhoW5hKhU4+iTEkzKbYgHM+w0qd49UqWQi?=
 =?us-ascii?Q?eOLqUgn/XcWiaHZ4T1s3P9Uj4Hob9tcGm4xEPzdJK6hMcdEx/MGYfJWxn37g?=
 =?us-ascii?Q?q0DaE1ShWhn4t7Et0wSfiEvjIYqPLuS3RozOcfyaNrLFxsiEpV0tt72M67AS?=
 =?us-ascii?Q?/iMNzJNnOTOi8U1p1qeLCq7icV6nAAQunOe/9q+95E+oaQ7Dafbi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc53f701-a96e-4749-30c0-08df5ad37d75
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:47:30.0353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N+brLqCD32YzQEWpTdQQplCGiJAsXw/B2xdDob8a5jvoUe9NYam/L7AchCgFdhelmn026q4q/+HagSgSpYgJmx1gJX8K5/IBq9YJZZrGPighW1sjZkoBtmcuAD4wHm4m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8502

On Thu, Nov 19, 2026 at 07:22:07PM +0800, Guixiong Wei wrote:
> idxd_read_caps() reads DSACAP0-2 whenever the hardware version is 3 or
> later, regardless of the accelerator type. On IAA devices, offset 0x180
> is IAACAP, which is already read by the separate IAA capability path.
> The additional reads populate DSA capability fields that are not used
> by IAA devices.
>
> Restrict DSACAP reads to DSA devices, matching the device type check used
> for dsacaps sysfs visibility and SGL support.
>
> Signed-off-by: Guixiong Wei <weiguixiong@bytedance.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/init.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a3297564..1a8638adf8c7d 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -560,7 +560,8 @@ static void idxd_read_caps(struct idxd_device *idxd)
>  	}
>  	multi_u64_to_bmap(idxd->opcap_bmap, &idxd->hw.opcap.bits[0], 4);
>
> -	if (idxd->hw.version >= DEVICE_VERSION_3) {
> +	if (idxd->data->type == IDXD_TYPE_DSA &&
> +	    idxd->hw.version >= DEVICE_VERSION_3) {
>  		idxd->hw.dsacap0.bits = ioread64(idxd->reg_base + IDXD_DSACAP0_OFFSET);
>  		idxd->hw.dsacap1.bits = ioread64(idxd->reg_base + IDXD_DSACAP1_OFFSET);
>  		idxd->hw.dsacap2.bits = ioread64(idxd->reg_base + IDXD_DSACAP2_OFFSET);
>
> base-commit: 666539eecdf4db623f5e3c3e55cf9f2dfad24aa4
> --
> 2.55.0
