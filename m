Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367231;
	b=1lAUiUAWTvvBlTQhveV3Qbr5aHpdqsXX0M3onlnCurHQoE1ZMlnP5ccxb6lfS3UklCBq
	 fxjkN32Xe/17hlRS/JjZxjCQfSXqdP5rQS9hmoJkw51F4ajdj/dHEenYhUw31zPaGb84+
	 8DHm3otKpwR6dtk/ocVOEScg3LkDq6shbfrngmpvgO4n+lyM1203KLz9oX3IpcCjAvx0W
	 FrmU2Kh9HulTMKyWT8KRQ4E7Ac1jqkiK4IsKvtuXBtLiEcdScyz/ZwWbZoEGwoJAvIRNv
	 YbxelAM9MClWx0EHQx2FmL5C+z7P/IgFXZQ4spBjhlr+/kJHECvMqvcuowGyLpsgGRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367231;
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
	bh=J0/VLpm543rDUmzF+PiJldyIbnbFc/Y3Hk1bkc0jM9I=;
	b=B1hopwp9tQE6J9Sm3yAk2UmBMNmItreHUZAce9LCAQRd0wlpUfTeOGeRCGqDl9cJVOGD
	 FER8i5tGyXs/uFPiGi0WCfWUTiVzG/6GsDSsRVOCcUm4ocyWXgIbrVz5aJaumWoT+Sjh1
	 NX1ytp9/ptyItbj6VLKxQL01rIU8acBPRiSltiBizvqnRCR9jvtzL5sbH4KmSriFL4Vob
	 V/vysJDGJQQhLrzJtjxiZuVcIttFuoo+dds9zuLSL9h9kGGtQLh7QQyBDV6b6xj5qaumF
	 iZKYHlAAlFaJ+ldR26X38nqqC+vFzyrtHi4y3Kytvt7yNGHjvfo/4x+6T2r2ALbjVwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Nl4XMMoT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.48
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013048.outbound.protection.outlook.com [40.107.162.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC3C606A31D;
	Tue, 15 Dec 2026 20:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Nl4XMMoT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x1D02IrFi79NtdKDYrG3UtXOtpGCX/zYZSUiiYSTJ//YlwfLbL641wY25mGki3/ETtdmSgF4pdDRVDhyzmXPs+HSOHo/q4tolfMUQjFM1xUdL75k8ZooZUcWPsOZJJjWUYwkVaBtT/oNWccVPv+S/pzDgFFSPEsMM7WvuiiEcc/RLpZO1NwL84j2aKyGkq1b7oLoyAMfELJjfM65kFhId8d5yHnNpUgvGnymhBBYBg9hrez+1NQJlXhN4mIcwvwFqLmVvd18eDs3pGaKJ7iXhL8sZWc7A8hbj0wHMZZZdAZ/9n2f3y8ODp0Tbtl9tM3SUrmk7ADYzxBUpOfxsp2o7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J0/VLpm543rDUmzF+PiJldyIbnbFc/Y3Hk1bkc0jM9I=;
 b=slDHkTVeKjzsAfXVT9HcVww2FWujQ3E9SWw270AT2szco6G1ywBVbSGm13OFjjwqYFw5C8tMnOOTQ8cU0ANEfBVjUli66xNVdi4P+ycYfAF5qtyh3HEv3XITkkx6XZj+4yHCGfOXkXm5SlLH+ERre+8HozxIKXMYFIQDJ/R/CdpKoSZpj/WBdemLp0NaClqMZn3Fo4iqIsknRWBdikWic9RrD/Y5uuWbjoWMC+8iNZ4ibjjywKsKLWmGk6zFgCu3kXDahpGRs9lyWk4DIUM0YfJ1P/3bfrdZ9RT1Gq/Bdk/mxVXER86l9G0qeKdT3tYubq07tG+/6KU0PwyyB6+pSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J0/VLpm543rDUmzF+PiJldyIbnbFc/Y3Hk1bkc0jM9I=;
 b=Nl4XMMoTA5hlSeMaAUgEcql5JJGNHyQpi1kvhDZ4LZ7uy7qyg68PjiQiiXcxUdkGMg5fvOXmpMjMdX1mm7MhR+fCOEtht1KzT/NsNFK+fAEcIeqBMF+39DRHjkTwqu7Dl2NUsJhu8H3Wfhn7pEp61pCgtn0ZWYi8sodbqs8B8uG/eU/eFGHJ0XGCiUpwhaxYdfAGl/gtVZg+/j1z/K02/+KKh577VVo4AWWEMRW3Q+NgT7UR8u+l5cLAMM1Uj6oMZoBCwKsT5Z9wrRTNXsxMHerUZdwm+bca7Qe3+vR4QApKSnQh/o2ebhlS9TKRrRXw2gPvMLZShxIbcYAg5BFZ3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7633.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:40:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:40:27 +0000
Date: Tue, 15 Dec 2026 15:40:21 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/8] dmaengine: idxd: Fix the device registration
 error paths
Message-ID: <ayGltV0zuffUUwEK@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-4-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-4-25a4691dfb9e@intel.com>
X-ClientProxiedBy: CPCP307CA0009.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::16)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7633:EE_
X-MS-PublicTrafficType: Email
client-request-id: d8195845-af47-486d-8d6d-64a49c211d7b
request-id: 6269964c-837f-40c4-5122-08df5aeba6b6
X-MS-Office365-Filtering-Correlation-Id: 6269964c-837f-40c4-5122-08df5aeba6b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DtfMmaUnizyy370YJ25Z5oPV0tnbSaJ+E0h5N5kRSFDxqQGElIsZap+i+tKhhejOXBkDEX4auSDqWs9wSELbM0Ctv2LlyytZU0KnxLWjzNxCwAZkiWudno7asUBdmrE4WlLHCEVL7KwqfV07PkvYKkPYSAwRx6TPFp0669BwRySEs1/5lp2sknftm+84kEWysmeZ50PqbFP4LXDpbT2KK7SRCjaL06FIddpY7nZyQpj80wfC5SgOuMFTfQSAjugIteGxVQ39dtwMm6BqIuO7lGyGnMnezRVH4/A5IXdAWSYvu27fuUxeH8axFI7YhLd55gaIiewMR0s44Vvq4jrgVqGJVQCHot7yHm8CBKEuGsMYNmvbadwxqMrhYk7kZYGgQ4p6/mQP6chOm3LrM7PN4Hi9ir5o3V1IT4lzKNQngf+7PGFQbNB0pwZwSxncP3Is4v6TBNfeExCdEWDGGTvu4aJVNIvLdzK8WOHO0fh7B9kMJGAPMv9mhSB6O43HeP+8mZNbEy+Qqq5x3EXVxrfBMUIWlZQWQ8jo6TWyDCfqJzJgjNYDhXml689USYzzaBoKMwejVfl9zSyiTsvc5cDQyvYOidKokxDhw2HbbQdlvhKSDnS63jW7eK+nVLdtTag6jfYnbdrquJjKwxUY6MJnbxmg8+C8wexzsi2OHuttZ9o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?27Pg6GJtXqPptebMJxN2PJlovROAIM6Lcd1vHd3/8N0XpjYnLkcjpBf/pop8?=
 =?us-ascii?Q?LL6jnA9UFHO3rPWh3YupdReM74Fw9Wn22kzP+ZdSjmto3T/T3Kr9OK5OgVOB?=
 =?us-ascii?Q?ONS2vqzHaiPlvyZNjPouyhEqPR3knfpB0/2naDVIvgDccQkfjpnt321Cg419?=
 =?us-ascii?Q?UZp4AdDIl/xeyibELOOPpTkuGnfAYyHPOt/x/Sh1yfHDDlbgvdiC8im5QFs3?=
 =?us-ascii?Q?/NJlZPMMzz/9OxLTUiCSYRW27g/4kCeQlh1lES1NyKAvh+qb86iPXrpi1klg?=
 =?us-ascii?Q?mEfyeShJpXonRO35MHcqLi9EPeHuy1+8gQYljHhKY9Jn/XTQxvg+muyLagjx?=
 =?us-ascii?Q?pKqNqZFVKEsAubGy8TlxBIyJ3zWwWvoIMXhjgtpWRx9Z6uUrAA8vyO7Hf0wp?=
 =?us-ascii?Q?f/IlN8kjzNk8UbAqv1piAGnsowhuxLvSJlS8oBXqtmVBw0dTTVE2jQGoNVOv?=
 =?us-ascii?Q?lolytO5o9qnWyuTPdVjJYrS8/yNcic+q4izaKp3qe7PkHU+CYyVmwYfm03Fi?=
 =?us-ascii?Q?1B5aKPOK95+h7nGpuw85QA4EYYQd+/sFCCdpS39X2oM8o/YMLzPn1oYKXucx?=
 =?us-ascii?Q?+bVtHt76BcfbTadh39w87Dto1fPyOCnOP1oX6bCGHzFSwPT4nfqCp+XCThIo?=
 =?us-ascii?Q?cJ6z32LIkAKXoeyMY5FcU4k4HnbHWbb56gBBHwElicXMZdIfgeozIQ+wg63c?=
 =?us-ascii?Q?uVcAtqyChWAjnMVxeiTji4fvhjgvCME8evQOgS66jtef6l14K2YBbbqkAbSN?=
 =?us-ascii?Q?nRNutZ20gfcMFX4vFzVQJyDPF1oL0MwysUnaGmAagIf23CnBVcnhoFyealSC?=
 =?us-ascii?Q?5UfVfVzJbiopDp948KW8Tnw38MUkR0pbd1WuzhBCqAX+dLlMvcyELVx1Qw4t?=
 =?us-ascii?Q?Go6AmCjwP05gAqnUi2+6QRYQtkUdcq1TVM81aTkbtnZiLQtUH8SuH4/fi+Jy?=
 =?us-ascii?Q?YF+kCiUIGnN3P3JROJSuBOZoQjU/qTT12mib9dBRwYooCqBA+A4cCX9VJBl2?=
 =?us-ascii?Q?WMIaImKFSoyJeFfyxJyIHVOJMa0SAplMPHN7kskr27FbUkXx3I/D6Y6Ti9pi?=
 =?us-ascii?Q?Fse4nmJQ3ClbJA85vBSk82ST9tK+/S/cLOeswIzFJFqb4kIktOZqo/rsVN4L?=
 =?us-ascii?Q?OtHbm0D39RQxx6uz7EcS1bFcztCEARNseSVTPdwvSFjomc6BP+A6lvfH/Tn4?=
 =?us-ascii?Q?XwmKgDKOC/gK+8u26TLQfWqcUFYf1cTRvBMpQGMDP56SApZzNJe+ehHW9tAa?=
 =?us-ascii?Q?hz4IQetlxgu2O9De2OeRJxIksEyr2tuqBHeW7/yqYEe4BpSrOrk5XOaPy3yO?=
 =?us-ascii?Q?O3M4qVdfHw09FPVpjlY9u0xJLi/PfZIZgCGriMn7D401EuMW6gRlcdHfrXK/?=
 =?us-ascii?Q?V55kb5RRPP3qWXlrRH6mxG2dzvUUJVn3wnlF6x4YRpzdW/R6xRbqzQPUL24P?=
 =?us-ascii?Q?/ersU/ZdWtChhUFn3l0Eys2to6NbyVOXzSdZLMHH64LO0zq9kE76rOzCANgA?=
 =?us-ascii?Q?cVD5AQYzGuTlSFQ+5r1RQb0A1ZzXj4dhFREnzL6SmEDHOHU2ntp9iUqBfHqn?=
 =?us-ascii?Q?3und6zS5C9fD2/cgM4M46uN8YJi1OdRif2b/ABOLOTMhS8jnq1NRtWq5hx6W?=
 =?us-ascii?Q?UzhlKE4SZdVUXHbUcnAUz/1I/R7zSA7EdR2VejFzPwjVDecsWzOOcdsYVb5J?=
 =?us-ascii?Q?L60GeyjFGR+I8n3lOLGm35/iwUAme06S/M0Sx0UArha0QGhQNIiT/M6sV71v?=
 =?us-ascii?Q?eZyYn+G1MKsvnNZTb8+hBGeKaVe16lRyFl0Oofsy49C9C3E8mT1z?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6269964c-837f-40c4-5122-08df5aeba6b6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:40:27.1286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r6fPOKElJquqhAevCKofxqJ+02DXtQZ1XQRv3cRGVkBb3rDAcxXrSe7cKQKh0xwhe9fM8USYVzyhr7NXc/B1Z9SoPuU1k4APc8JBNBxQt+IWJdxTTXTX9836FZSzV5rT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7633

On Wed, Nov 25, 2026 at 03:49:02PM -0800, Vinicius Costa Gomes wrote:
> idxd_setup_*() takes a reference on each wq, engine and group device,
> and idxd_cleanup_internals() drops it. When registering the devices
> fails, the error paths drop it first:
>
>  idxd_pci_probe_alloc()
>  |-idxd_register_devices()
>  | \-idxd_register_{wq,engine,group}_devices()
>  |   put_device() or device_unregister() on each device.
>  |   The last reference is gone, the device is freed.
>  |
>  \-idxd_cleanup()
>    \-idxd_cleanup_internals()
>      put_device() on each device again, use-after-free.
>
> idxd_register_devices() does the same, with device_unregister(), for
> the devices registered before the failure.
>
> The rollback in the helpers is also off by one. With j = i - 1 and
> while (j--), it skips the last device added. When the first device
> fails, j starts at -1 and the loop walks off the front of the array.
>
> Only device_del() the devices that were added, and leave the references
> to idxd_cleanup_internals().
>
> Fixes: 7c5dd23e57c1 ("dmaengine: idxd: fix wq conf_dev 'struct device' lifetime")
> Fixes: 75b911309060 ("dmaengine: idxd: fix engine conf_dev lifetime")
> Fixes: defe49f96012 ("dmaengine: idxd: fix group conf_dev lifetime")
> Fixes: ddf742d4f3f1 ("dmaengine: idxd: Add missing cleanup for early error out in probe call")
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/sysfs.c | 40 +++++++++++-----------------------------
>  1 file changed, 11 insertions(+), 29 deletions(-)
>
> diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
> index d5ffc641c856..87fa4f43e27c 100644
> --- a/drivers/dma/idxd/sysfs.c
> +++ b/drivers/dma/idxd/sysfs.c
> @@ -1864,7 +1864,7 @@ const struct device_type iax_device_type = {
>  static int idxd_register_engine_devices(struct idxd_device *idxd)
>  {
>  	struct idxd_engine *engine;
> -	int i, j, rc;
> +	int i, rc;
>
>  	for (i = 0; i < idxd->max_engines; i++) {
>  		engine = idxd->engines[i];
> @@ -1876,15 +1876,9 @@ static int idxd_register_engine_devices(struct idxd_device *idxd)
>  	return 0;
>
>  cleanup:
> -	j = i - 1;
> -	for (; i < idxd->max_engines; i++) {
> +	while (i--) {
>  		engine = idxd->engines[i];
> -		put_device(engine_confdev(engine));
> -	}
> -
> -	while (j--) {
> -		engine = idxd->engines[j];
> -		device_unregister(engine_confdev(engine));
> +		device_del(engine_confdev(engine));
>  	}
>  	return rc;
>  }
> @@ -1892,7 +1886,7 @@ static int idxd_register_engine_devices(struct idxd_device *idxd)
>  static int idxd_register_group_devices(struct idxd_device *idxd)
>  {
>  	struct idxd_group *group;
> -	int i, j, rc;
> +	int i, rc;
>
>  	for (i = 0; i < idxd->max_groups; i++) {
>  		group = idxd->groups[i];
> @@ -1904,15 +1898,9 @@ static int idxd_register_group_devices(struct idxd_device *idxd)
>  	return 0;
>
>  cleanup:
> -	j = i - 1;
> -	for (; i < idxd->max_groups; i++) {
> +	while (i--) {
>  		group = idxd->groups[i];
> -		put_device(group_confdev(group));
> -	}
> -
> -	while (j--) {
> -		group = idxd->groups[j];
> -		device_unregister(group_confdev(group));
> +		device_del(group_confdev(group));
>  	}
>  	return rc;
>  }
> @@ -1920,7 +1908,7 @@ static int idxd_register_group_devices(struct idxd_device *idxd)
>  static int idxd_register_wq_devices(struct idxd_device *idxd)
>  {
>  	struct idxd_wq *wq;
> -	int i, rc, j;
> +	int i, rc;
>
>  	for (i = 0; i < idxd->max_wqs; i++) {
>  		wq = idxd->wqs[i];
> @@ -1932,15 +1920,9 @@ static int idxd_register_wq_devices(struct idxd_device *idxd)
>  	return 0;
>
>  cleanup:
> -	j = i - 1;
> -	for (; i < idxd->max_wqs; i++) {
> +	while (i--) {
>  		wq = idxd->wqs[i];
> -		put_device(wq_confdev(wq));
> -	}
> -
> -	while (j--) {
> -		wq = idxd->wqs[j];
> -		device_unregister(wq_confdev(wq));
> +		device_del(wq_confdev(wq));
>  	}
>  	return rc;
>  }
> @@ -1976,10 +1958,10 @@ int idxd_register_devices(struct idxd_device *idxd)
>
>   err_group:
>  	for (i = 0; i < idxd->max_engines; i++)
> -		device_unregister(engine_confdev(idxd->engines[i]));
> +		device_del(engine_confdev(idxd->engines[i]));
>   err_engine:
>  	for (i = 0; i < idxd->max_wqs; i++)
> -		device_unregister(wq_confdev(idxd->wqs[i]));
> +		device_del(wq_confdev(idxd->wqs[i]));
>   err_wq:
>  	device_del(idxd_confdev(idxd));
>  	return rc;
>
> --
> 2.56.1
>
