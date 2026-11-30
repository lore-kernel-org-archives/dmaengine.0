Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796073193;
	b=IspaKIU8YQ5cmti+rfPL9eUcIyr5iB3/LYkoY14lbEHFIM3IIDSy7+J8DimJV8b/b1LT
	 /jMCfc+lETWXJkEw85LV1k6Tex+eQiDDNJlEDyrT2/IIFN4JcqmoT2ndo+2DzNjgZaxX/
	 DEKWWh9zzkJhhqvrcG0Oy/M/e1QFhHMbD1TZalUVBIzc5biWmFpwRIR5BQaDqQZz/iF+8
	 vRLspuxUv2YjmMAbHVt0T2RFlqdBjH+qwpL7gOCM8zDDcijxmE4gwwc32JLuPU6EzF5Yu
	 QXEgsYLUHufbIK0DDvtXSEDo3vvtKP2lGQn5up5vs7bqzpxTLynINjdhQ4RVT0aTXnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073193;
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
	bh=YuKBkcb7S+4QoYUkyl7TmEsxeV8NX4AGq0IzzxM8QmM=;
	b=WDDP4ZMlWs5FfaxG+0FpSV9uQUOZUu2Kac31Z92xquhwt/HW28tZpulisN/Olg/+Htm6
	 ++feHL1IZutzGxTxCoGYLWSMZ3W5GhcxAkIGsEVEAii1VPpa1XcLBJEdf9x4uiMp8tKUM
	 7XgFnUML440PskhFnjQ/aHyP5CFjh/mRMcPOH5iS7LnC4WeNnTNHPHcg9MY6PuTxkIFWT
	 jsrTPjsixlOP4WedjmaXHHCdRRuZM1RTuMrKhjmCbV5cuZsUpxgKkbxqo/S9bNKj2F14l
	 zWOFSVM3qYeJHNnAVagudA9sme9XmI1ew4ap/umFvSF+z+/CVB0gvBW+ixYEkMtgXlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NqKqzzyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.55
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013055.outbound.protection.outlook.com [40.107.162.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF49606A32D;
	Mon, 30 Nov 2026 21:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NqKqzzyN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NurgnRwiy3u+/JT/PWtmUXVVobjkc2qvxTxg4IlxRNnrSmNyzSHAVAZBKSukgOKYa/mxiOK1RAZNlQrT3JtcOuWEAkWq5pX1EvCGvV3VV9t97Z1mZN+S90az4huGMibqV002fIpAloQvxDlwXkq1bQeTt2rK+AvOAUI3AwUJC/uUs0WZZ5mxVu6XCbWfMqPs0GCT7VCvtisvyZkGQaIbp05zagJAgqDGZtrRT6f7oI91gLdMaICPW5nQlW3W5Ir814GP1/lvjvzzj9WK/DWHuYNdIFU/XG9W4ei02wU8IIEcZ+1HK5pKAsxNl7fao8hS5A/IZ8iT6xwttLWJugUvAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YuKBkcb7S+4QoYUkyl7TmEsxeV8NX4AGq0IzzxM8QmM=;
 b=Eyew1LN5KWSQLxu24ZKJZX7vhBmkONNMpq1VERSaZu3f5ZMhirerAlMQ8U33wSEksA6dtHkbg8pd/oW4PVAmRrSNPWo2BDlzZQwTZ0qAPOwuaIzxyOR8LJfXIqo9foGYay4wohI9tQ5wTD2jGtsxsg91kMHwJlRQZRCZMbnAGzPB1Dy57k/bEk/eLkVKrC7vXLxwuZ/qO1Yx5q32G/YN/Lmu41c9ub9voP6vhJMDYySB3naGMATN0iQFCvdBYG0sHkNa4L0jIeYrFu/wOw0pVX4nRsjbBwneuTd2y5lK9dw/jrISO5V68o2CLDxx9qz9I+2ILMJ5qivE0qaSJ8QTGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YuKBkcb7S+4QoYUkyl7TmEsxeV8NX4AGq0IzzxM8QmM=;
 b=NqKqzzyNzORp0EylzZnbPLSLLeTmyh5tFoiaa2tUdzSApNteQDY0GdcZaLfbWHfSGyjznOYiSvN6upYCoB56BJOt7ai/j58VuFtT34aX8WjEU8CHMu+imf7ffZt+2eqRMax7A/RyPiX6mFEGGzIQUiXS9+o/+KxXDLbxY8mfUE+irP/VIwkVao7onrdpz9K+CUDp4Ih3qHIC78RH/oFt1OCUAYCObbq+FAHPfTuwFO0mCU1c8hTLP+nmIj2fCDjMsCu5J1RsL+gYzkoiNWlYgHkfRi/tZlhYLBAC/DHIoyZsKZh4gfZIhKKY/pFM9PuMYVqMXN60XY18XRqL2kx19w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11000.eurprd04.prod.outlook.com (2603:10a6:800:268::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:13:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:13:09 +0000
Date: Mon, 30 Nov 2026 15:13:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dmaengine: put a channel device whose
 registration failed
Message-ID: <aw3m3BW9j6giB025@SMW015318>
References: <20261130195203.1901143-1-daniel1.byrne@intel.com>
 <20261130195203.1901143-2-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130195203.1901143-2-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH8P220CA0001.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11000:EE_
X-MS-Office365-Filtering-Correlation-Id: 93b525cb-2a22-4d2f-6633-08df4f26bc2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	TPVRv/GR4l58YXGgy7Al32iLp+x1rt9+O3wsl+V613LW1MfChEvKPrC+8szvZs6B/ibuQg2USfu2A8bViRYsawFz+vHrLEXy0Ko/JylHzjOSAnM1tTXhmUd0JOL6EBjTBXsFvcjYEC0pOaw9hUvSCSqVrSU/+pEMTs5FnrZlql/X+aD/9sbpHjG6GFk+S/8VocBJsAfDj3GIWiJbmsANlW7bqxbMCAkcHX9pOdxuWeVcBwiV9TkyUhdvjaEE8NBnzjdrIjHMF52tufhsWCvySuZjAiB1M544x7PbYitvtxo9fTUS1CCrp1CiZZibxt238JxOKJDqqDXFJvmGKtMQacBc5zb0kPM/W2uIk/IY9Vd8/8O4TSXRiAtyFbXPJe6diaJZeJPc9vx7+biS1HSBhGxUGRPlLEnWteuqEOpBHyP+nPIzMivpUn8bZx+KCaf8fi43g9dDH8I8vYZshgFZ5F//oLrpqGyFTovk9UGN5dW3mV+7ptfwebzvDWn8bfsri9q//p3OxbQ1TgRgAcuArNpFYJ8ta+/+AQrGJBb69i3fwF4j8tOZE0Yxkg8axAYFdXTkznfJ9VjizJTU4KVhf5fyzfa7lV7VjuqKm17bRA4Kv2SvR1dsmoQCAXgbgYXo
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iDKAS2WnlUaK1ZPW31bG4zYdch8jLrfTllzmfGkcMM9EF95B2M+E2tqXDxE3?=
 =?us-ascii?Q?CGj+s8rImdLCSxXjl3llf9sqAMG9hkGsfFIBTo/UccOZ7tztvVwcVm2JiTg6?=
 =?us-ascii?Q?kN+QiRf6jHxs+t3K0XJJPyl0KsuCnHX/OWzZtylylB9WfpbH3pUDxVM1EemE?=
 =?us-ascii?Q?nc93o24Su1AKq9KyQFB7LxXmNozMonJuUbQtAjLAdlrwktmQy1nB1kMWKqSp?=
 =?us-ascii?Q?J2GJLf6Jt5osb6JH2kdOEijhmS8xa4szdsCXzNUoos6rqX3GFXXj8wst7TBw?=
 =?us-ascii?Q?abD+w1TAoeXVHfruFMkvTUNhIMuL3QPYUQ5CRJzG7HhwuvSJDlFiNUvHEte5?=
 =?us-ascii?Q?+ibiJPeGYxv2MJs7t+eYu1SyrmShp9BjUqVWTvPC6GmFFPdcqEW0323Q5Fi4?=
 =?us-ascii?Q?VffUbAyADIJX8l/vTcre1CefKP7BM+siK0Rh274BLXqspz8Q+D5uohIiTExc?=
 =?us-ascii?Q?aWdIHl7j0NI+1wvbiNUe+lZ9U8IyxrNQUt+U0ZzQiss4nGNMvTsLrjDTRr8+?=
 =?us-ascii?Q?d8/fIpqAm3KAQ9xzSZlfrJCIZjxr4W4fT48UT7ZOC9ctP2UfqHd+pEAjG9KP?=
 =?us-ascii?Q?pU7BMcHNkx4vDQ9RyN0nqO20PTN1REsZQgQAf27O0E6xU6gRyK4PId3pIST3?=
 =?us-ascii?Q?wvCmp/oBWeiBmA/aggyn0KeUCvg4puWVqUqABHaJcwObigHFMtJToIzxdVT6?=
 =?us-ascii?Q?M8SScrAqCw4sRupftX4dYu31WASkR2+2q2rs1MUDMi3KK9WvW7axrMoAKPrQ?=
 =?us-ascii?Q?5wH3rbiYqfNff/k1rpn6b25yvmSjVAW7k8Z8J5+AIHEd1spessA02HHR+4bS?=
 =?us-ascii?Q?LSaMoRTgeeEIe9Ad2liEg/fbGNpTYPMpSP/zGlHbSx4SllVy4zZcRb5mke6Q?=
 =?us-ascii?Q?MoIWTiFS0DZogUu38s+9/ftXx7rEAm6ffyjdAKE0daXi/psvCOySuTvC/uNk?=
 =?us-ascii?Q?iNCvoPaUToUNsjY8IrAoZCWg32rjM+HXT3XsNZ5DyfjA0p345XftPVvCWn6h?=
 =?us-ascii?Q?IC2Pp8s8wvyv9kuVWWVVr58AStsdjGIBuWV4wrghO4J3AQ+AEk5oBeluW86M?=
 =?us-ascii?Q?raeDCxBnnEtcpTrkPcagaE2f8TmxUf/Kry8K+OVZ8/rw92/5iSoX15mnYocq?=
 =?us-ascii?Q?DeAG9sin0SVtb5uuS8rAWWpPgeHRHu9aLzkRqIStessSofGaGViM13llkf+g?=
 =?us-ascii?Q?IRKBapHtlbmQSuTEcO+kB+Q/XTt5k7hZATZyFa1lIDer2h6Tc/7vnSc9/JwY?=
 =?us-ascii?Q?/44Ii/sQYZzhY9LRNUQ+3mEgYZtBmwBcW5AtBMAe7PVn+lfcZpPYjT7b6RoM?=
 =?us-ascii?Q?ZuB+t8ye4xBIawJltqo5+vtxBZwbgEL5vlQD4eKyI8syI4lzv0x+wqVN3yFk?=
 =?us-ascii?Q?AkE4u9ucW8iUW0miqrSuoo2esoNNPgxfwjPw/06DaLG/QrxtQSRicpkRHOm4?=
 =?us-ascii?Q?3Ot6c/NsYGEjT+1tCkb3bzqEZxHRvvDQVddeoJe4qUV/BwUV677m14IN6Vip?=
 =?us-ascii?Q?bLbLoL/cVwTz0nuaOg+3Mwi8xZoT2BBvTFQH9CT2lfHm97yiIQbJk27KNfzm?=
 =?us-ascii?Q?w4b5ahK8/y689UahtUCACE1LmXg+V7EBKJc+cgjNgUyjwjeIXskIQapnLJrv?=
 =?us-ascii?Q?+bRuFz6RCFfaQfWZj8TiAaSLNENEx/ay5Mh4uJcjGHb6ZsmVTV/1ML0dDFci?=
 =?us-ascii?Q?5Oa2SHM0Gm5pnGBMEpyIxIW4GDGpeFgpDageDVEH8jHBTLGX7SnF5ZkMEyvK?=
 =?us-ascii?Q?R2QdIM0l6ld1bFhA5/ziUc4szWNBOv7VJbsHUkJyLzUPOwOHyI9x?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93b525cb-2a22-4d2f-6633-08df4f26bc2d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:13:09.6367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qRe4jw6kQQ6m1bkmQGXgI3PjfVE5Ghtk2gTzJiFyzmFHEAMmpQxFKchY28b2h7kvRXW+Q5XQg2OataWKsdYp7yuOiydpYW72R8vYl3KZm57WNP+FPHJK6j+vM3hY8/up
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11000

On Mon, Nov 30, 2026 at 11:52:00AM -0800, Daniel Byrne wrote:
> __dma_async_device_channel_register() frees a channel's device with
> kfree() when device_register() fails. device_register() has initialized
> the device by then, so its reference has to be dropped with
> put_device(), and the name set by dev_set_name() leaks otherwise.
>
> Drop the reference, and let the release free the device together with
> its name. The channel's id is freed first, since the release does not
> free it, and the ida label that no longer has a user goes away.
>
> The registration of a channel failed with -EEXIST when the channel was
> handed an id whose sysfs device still existed, which "dmaengine: Free
> channel ID after device_unregister()" [1] fixes. The registration can
> still fail for want of memory.
>
> Fixes: 257b17ca0303 ("dmaengine: fail device registration if channel registration fails")
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> Link: https://lore.kernel.org/r/20261110101607.13784-1-zhejun_huang@linux.alibaba.com [1]
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2.
>
>  drivers/dma/dmaengine.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index 2642abf105d7..b1cb466f376f 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1126,15 +1126,21 @@ static int __dma_async_device_channel_register(struct dma_device *device,
>  	else
>  		dev_set_name(dmaengine_chan_dev(chan), "%s", name);
>  	rc = device_register(dmaengine_chan_dev(chan));
> -	if (rc)
> -		goto err_out_ida;
> +	if (rc) {
> +		/*
> +		 * device_register() initialized the device. Its release
> +		 * frees it, together with the name set above.
> +		 */
> +		ida_free(&device->chan_ida, chan->chan_id);
> +		put_device(dmaengine_chan_dev(chan));
> +		chan->chan_dev = NULL;
> +		goto err_free_local;
> +	}
>  	chan->client_count = 0;
>  	device->chancnt++;
>
>  	return 0;
>
> - err_out_ida:
> -	ida_free(&device->chan_ida, chan->chan_id);
>   err_free_dev:
>  	kfree(chan->chan_dev);
>   err_free_local:
> --
> 2.43.0
>
