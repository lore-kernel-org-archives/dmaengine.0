Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367325;
	b=IAsofskfYn2wfPGNVRxU2Kwkq0XPfwC1AJCcU5sJ1Nq4RTXUI0S3OiA9UBRdIinReYsM
	 cgwO0XR7cSFLTM39+YijaG4SZESBmGx8/rQ4I6Fsbye5T4kzDiXch84RKXzO1H2L/BnI6
	 7H3WsY2CSPBUHQeVoaZpeAve5txPYmvf6gQAJdBeMmWNCP5DtF7ArZnihnUVcb1EknL8i
	 L/TPSdt2xqmcInklamsAjCWdclUnZ2XN3QUk4WXIb5V1XnQnUoIQfu6IXPXvd5hvml0iU
	 S9kFP2JLclbJJ+kH/1qA4s7JurM9wF3AU5VMJ/BNfJ0Uuuk57xQsqdnI7I4iPupNDPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367325;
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
	bh=ls6mpzzSWlsOV8f37NVW6UovEd+yG8EK8MsGXhQ5/uY=;
	b=u9PlfPVsvE1IywBDNgbKGwU6PLqRbc1ZQV53dtTay4TGDrjki8vCNfsa2rVimiuBe2v/
	 RNqZbp+Sz2aBsOM5Pdr74bh69657Qn2oe8dwaT4U61CvbDuD4Z+dgCvjtFfrOoVXfkpg2
	 bejMFApUKS4tnKlOhGeLzV3uUTdk/rvhF8fM+55HNf2fB558f0efLbkXLmKY6HAkZ4R9g
	 n+ZJVnBezGIl3Pjq3grZ4Vqm//a67NERRcgqaTAyu6P58oovhvJ07h1mn61hYv+FExBVn
	 ab15YTNrxOHv0cyDcysn4jg5x+AhhKcLuca3AMWLmEOqfIwKT+lzliG7k5HzYMFv9ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UsxkOvMe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.14
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011014.outbound.protection.outlook.com [52.101.70.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1E3606A31D;
	Tue, 15 Dec 2026 20:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UsxkOvMe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sDt4V90rcEjo0SeXk9cDhUpS04R/UCS9F8i3JqIRwVjGcAEE17z9L2ZoPzXi/u23QPlQgwS+IuvXr2SsHZGLfMMNJkLZlmbwgV0eT9Tu2F6CRFitz2LvaaaLnatqvJJJpS/2dUzCK7ihZlKV053feQBBcrZLhhhFZ7cvfCn97y8lnpTTYwDAXDlK+TftqaBte3LMiG3dh4FQr4r64Lh+9zI4DyPQ7EyimyS/m53+TgIQNYRJFZshlcDmkPU9N+1Hx6IV8o6KbslN1s/NRORSNdzaJArEIIqcsqz5c/uFMLjbl7wLsU5ge3LYgdweu3O2OpKEsHyt4Z2m4AoTIK3CRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ls6mpzzSWlsOV8f37NVW6UovEd+yG8EK8MsGXhQ5/uY=;
 b=StzrekVG9ifKnQ9un5FJRsatxVrAD9r/wqEVieW5eJXcsU7hlv5rK9QZNO0jYLDqQFDbTDAzw8z9FXiVthF9jTCX/hBvD3lQdgu4DAXZ6yowtcgP8VrrFIGJYyq1YFqGdp85jUP6cGYVAbbQx6WkA+v8V+pIr3Xt8B/9aJ6lA5jaRJHdlkS3CUgdUaw3a5eVQoRvQL2OjTr9hxwF03nxGof+x4uyit3etnHUIHFuo9ZKExFqTZAszwRMlR6s3iTfb1ksELsofyym+PgyYU7SbGKgEh78EK8lSKzCj9E77aLuXaSGxjqPP0z+yaaLBuQnsUnD7N3O8kctG9WxBHQl8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ls6mpzzSWlsOV8f37NVW6UovEd+yG8EK8MsGXhQ5/uY=;
 b=UsxkOvMemE2hEr+NmVng2JqnPs7sTxI8k5WlO9tEY6vQx52nEU/B5r4jUaNXxdG9EYBWxkVqac/g6FWev6XllM+t4Pmbqz08ooV0xr/ePz3j+LBchvnTFTOjDPupj8BcVFl6TJefei14F41Q+ZFJvSh8HRK32EoujAx8fni3bLbZd7D7MTQsX06fENpoGCWvn6+9p5mLHa8q5H2Y2vLvptVPxKPRtLV8zLLPXN3QWJirYSBXrzqi8Ul5xjc7MJAJMJ+N2DGW2+kFgczW+mmyxOhpZI2EcqYG49Ahiclj4NMjqe061QMWBicb1QwJCUuDCMnRc4QGz9L2pAzQNFWXHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11504.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:42:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:42:01 +0000
Date: Tue, 15 Dec 2026 15:41:54 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/8] dmaengine: idxd: Fix error handling in
 idxd_cdev_open()
Message-ID: <ayGmEhHfB9BL_TEk@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-5-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-5-25a4691dfb9e@intel.com>
X-ClientProxiedBy: PH7P222CA0004.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11504:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6cce04dc-eff1-43c7-bd88-3431b8c23f9a
request-id: 6dfed902-efdd-4e83-d138-08df5aebdede
X-MS-Office365-Filtering-Correlation-Id: 6dfed902-efdd-4e83-d138-08df5aebdede
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261028144727099003|261026121527099003|261102123227099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iIa7jAGkKAWPEW9VkwemLWvprq2vjcaXOsj36hMWJsOor+wN8k6zMeNERZXtXsINA74hDymGVBJ5waYui45g8plgox+0uc9ThVQGTIJBRYgUnI5BgIp0PXP821HDlacbBWpRPEIciPuaS29yv963fsXepJtcnBUJqeGr7IXFVWYRQOP/RfSuW4MUcNGWT5rrreLRI2VH7l+WYwKk2qJ0Jd7nCESOBnDx7G/3vet5sFX9j49y4KEFf+m6VLFNGiK5MrlDALmQTC2r1EgZORVbw4PY3h+0nxq7QFVpv55C/KcoNVtTNjqwW4LdAeht8gM4mV1W7po7cZkP4ul4gmR6nGQ0td7CWWFXgiqX6BiGMzD9Ai2xYCBSiPtlyDbjtLLotxzF/WOWhPp9z8iD2IS8X5TNWocwDwiNdcj0BKY3v9G7JSiK1zuH4GxNV4+9X6yFXaj9uQTSqYNg2rowVtMjFHkzIMpOLHhJNlrYfJPY3wQDgpuVsZ9Rw5EnPUc864H3V6ciis1TtzqR2f/bRIRk0/UR/PWtOj8TtYan9Gd578FbpZiLgtqSTSJzndA4ZDq9F+1FmHnUKEiHAelPYWs2Jc9Oj5VDAw2vclH9mx0GBxcstYXyJBn+g7L9HT7PRpWu28+YTAz+gd/ZW/lYO1cs5/VicF/k06kWVCjLyu+6W0s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2Ge8w6/PRIXL58KZ12Cx+2kKgyv2lNJR1uKhpEkYxmAKqJfUjMKTjtxQZTKV?=
 =?us-ascii?Q?gCmkx4A+gYYAXNLRSJbyejXxgvZlhButWb83Kh/1Hzi0BRdc3l+y/P3PnvEi?=
 =?us-ascii?Q?GQIVjuP+cL3yF+FZSsQfZVUKmu0Nxz8Vak/oR/nGgaz5eQjPU0aAX3JWq7FB?=
 =?us-ascii?Q?9fALJPQoNJy1GqPZYPjamoQHRismqUVjptrxKqq16efEI8mLPRBv0CKyGIXT?=
 =?us-ascii?Q?Wr6j/rPaQPmynP+rJN9r6qjTTO4MAgVRJ0wvqsYbiNTrWYN62hGSFJuQ2WDF?=
 =?us-ascii?Q?Zcj+5R6U8C3eYWeXkX/yDA+gKek1KewBsoWLn0Bg14sj1eVAuLIHRdWpE3WW?=
 =?us-ascii?Q?rDFBCbm4vNo8s9jop3wk0vL4fNnOXMZihbS4PiDXLOHBDVJFG8QSG6W9MTvD?=
 =?us-ascii?Q?GpXJ+F0/Q85JXcYUfm/Kta0j+q65n6POOswz4XSPuk4TDMK0z8lmdCf4ASM1?=
 =?us-ascii?Q?xVEan5em7DmTlahYgDvAmT8Yu8YQHWXD12y1BvMSps8ufYTcDKxouXyA0qWY?=
 =?us-ascii?Q?1YAgHjji0JtuevGztwnGNvvHhcAtfKqKdaNtxOwNlnU2IoKoWffCVvOoyu/y?=
 =?us-ascii?Q?icVA28TJ9fLWhJyAYxF7ZFNrjXL2YXB9G8aQWAGZLFMDBUcmhx1btOhuKGf9?=
 =?us-ascii?Q?Ka3acgCsvPvi+u3GDqQn4HGFLhELSXUbv/5ObmEfeSCJLirBwSSuaRaVtS0Z?=
 =?us-ascii?Q?qgrW51XaOOBzIWd9I2U58Eq68nhmtM5wSqc5LTAZK9xDn+DXx19pkVrxES5K?=
 =?us-ascii?Q?Mc0+nowJG8NgXUdB0QOdP7rD4LRhu2/Zo7YOB0Rm/zpwCmEzU7bxjWZE0Ck2?=
 =?us-ascii?Q?RAYlaXz8CXypr3OMDU7+sOuF3PY/0T/EMmTNYUgo80OrceFpZECD6mQ8GnUD?=
 =?us-ascii?Q?ZA76Fm9/36uegHZXMoUjMaUSFumvqkRjmwqnd/bVKGbXSiR958K0IhRFtFdV?=
 =?us-ascii?Q?IRwv4GACeGBLaxn/hj6BtirgiOBYKkWOGQ783Q3fnabYgcTTO6uwAgJS/x6l?=
 =?us-ascii?Q?9hzW+XdRRuRHU9ScauAkwmiViIQ8TcGLBLp9Jj7lDR060ZR/WbnJeSfCMFOX?=
 =?us-ascii?Q?wAsME8wDbyFYzMcm711SDQ+KlCXgh7bEZih+JtI6hO/cDleBfYDW8tMon/Qj?=
 =?us-ascii?Q?GPhvFCWVRi7+PaSFDhR7s6pc3FtEnxXBPIwQBdU7Wh7g1+wRmb5if5azmsBN?=
 =?us-ascii?Q?Ej3rhpf+Xb9x32L+FmShYRJDqPxURBvjk83ASo0ucU/3AG9r158sSri4+sNE?=
 =?us-ascii?Q?mGEXtD+q2KWHBMz6FNxVhQEqTB5iJX4V+PkislcHZfV7kBcT9tiCOkDCilMx?=
 =?us-ascii?Q?am/A6nP1aObsEoo8tiPmt6dTS/LKD2ZaZET8U/5/05U3Vqtvx9gPiSV9DbMv?=
 =?us-ascii?Q?+d+LYbmEfG7CXmZDOEuB+fkJKiI7jFUhcNQPYsEhmHEmnD3AOcrR1GIgecRa?=
 =?us-ascii?Q?g2BKcScj8K8NWqSCZaHGYC6WKaK7La2RWNRyheYQbsKb2Iw/1gLt9JRJKJiy?=
 =?us-ascii?Q?mrAxEoqxl0k59AenWVDT5LledrqoPPb67njcbvCnGiQvYPgQghVQSuVBgq5c?=
 =?us-ascii?Q?tfUcEiF8XIfaljkHSV3B4w/7hkoyDwg1OBXqjO39o9FEFq4ZtiJgNwlJKT57?=
 =?us-ascii?Q?qdiUK+WMMaD6lUXKqiO9OkW6xVkR8IjkxYCRwWOYrhR2t/67QnN3UQnCsA9z?=
 =?us-ascii?Q?zDWKi1jA7ZutLo0HuwI7gvoR21a9HHKG9sila5duXIuoarKIVtPNrG6Es+rK?=
 =?us-ascii?Q?F89SRiTpizvKZdGuSoOXfooSwllkM97Y92ba8HoxB8K8mW3eeXg3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dfed902-efdd-4e83-d138-08df5aebdede
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:42:01.3482
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gSHWXSYiRvtpIEI5ZQCIkPZ8BsAZa4ksXTjWjhzrmDO1ddA8K1KDayJM8T9BAuRfplvXA6u+ZX2pQ/jYP6GqYv0WnL9Y5PpefKJkaM92G961vh207zJ/VwJTyMt2ImG3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11504

On Wed, Nov 25, 2026 at 03:49:03PM -0800, Vinicius Costa Gomes wrote:
> Three error paths of idxd_cdev_open() are wrong:
>
> - An ida_alloc() failure jumps to failed_ida without setting rc. The
>   open usually returns 0 after freeing its context, and the release of
>   the file then uses the freed filp->private_data.
>
> - xa_insert() errors other than -EBUSY are ignored. The open succeeds
>   without the context in the xarray, and the completion records of its
>   page faults are dropped.
>
> - On a dedicated WQ, the failed_ida path doesn't undo
>   idxd_wq_set_pasid(). The WQ keeps the PASID of an SVA bind that is
>   released right after.
>
> Set rc on the ida_alloc() failure. Fail the open on xa_insert() errors
> other than -EBUSY, and fix the "exist -> exists" typo in its warning.
> Disable the PASID of a dedicated WQ on the failed_ida path, as
> idxd_file_dev_release() does.
>
> Fixes: e6fd6d7e5f0f ("dmaengine: idxd: add a device to represent the file opened")
> Fixes: b022f59725f0 ("dmaengine: idxd: add idxd_copy_cr() to copy user completion record during page fault handling")
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---
>  drivers/dma/idxd/cdev.c | 12 ++++++++++--

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
> index f1af7f0d25d3..9343deb2e858 100644
> --- a/drivers/dma/idxd/cdev.c
> +++ b/drivers/dma/idxd/cdev.c
> @@ -264,8 +264,12 @@ static int idxd_cdev_open(struct inode *inode, struct file *filp)
>  		mutex_lock(&wq->uc_lock);
>  		rc = xa_insert(&wq->upasid_xa, pasid, ctx, GFP_KERNEL);
>  		mutex_unlock(&wq->uc_lock);
> -		if (rc < 0)
> -			dev_warn(dev, "PASID entry already exist in xarray.\n");
> +		if (rc == -EBUSY) {
> +			/* Another open of this WQ by the same mm added it */
> +			dev_warn(dev, "PASID entry already exists in xarray.\n");
> +		} else if (rc < 0) {
> +			goto failed_get_pasid;
> +		}
>
>  		if (wq_dedicated(wq)) {
>  			rc = idxd_wq_set_pasid(wq, pasid);
> @@ -279,6 +283,7 @@ static int idxd_cdev_open(struct inode *inode, struct file *filp)
>  	idxd_cdev = wq->idxd_cdev;
>  	ctx->id = ida_alloc(&file_ida, GFP_KERNEL);
>  	if (ctx->id < 0) {
> +		rc = ctx->id;
>  		dev_warn(dev, "ida alloc failure\n");
>  		goto failed_ida;
>  	}
> @@ -311,6 +316,9 @@ static int idxd_cdev_open(struct inode *inode, struct file *filp)
>  	put_device(fdev);
>  	return rc;
>  failed_ida:
> +	if (device_user_pasid_enabled(idxd) && wq_dedicated(wq) &&
> +	    idxd_wq_disable_pasid(wq) < 0)
> +		dev_err(dev, "wq disable pasid failed.\n");
>  failed_set_pasid:
>  	if (device_user_pasid_enabled(idxd))
>  		idxd_xa_pasid_remove(ctx);
>
> --
> 2.56.1
>
