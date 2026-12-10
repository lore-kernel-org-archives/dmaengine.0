Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910348;
	b=QXhM0pfT4DArPCwHiCI2h+RfedN6htqqUgsqSWim3IH6yTXodyZ/58o0VUApN9JcKjNx
	 NOmQIB1sCChPOkmdscn4Kg+0axlyKFYvYPRep7u0dNk9+ICf7dILfy7zYCaBTZstUd8S4
	 vN4W01byf4fS5grIuEqSxkE1EOb0SQUBKzyzOLnC7jI/TxccJMWcZ7swqycqBctY6caFZ
	 BrEt3SHW1pJt6AafUW+P1R4QbeGF+whpdIe19XFSUZd+7wBglf7kFaOgt/ZE4mhtb7yBX
	 kf10rfomllqP338aTmBS+tOln0goyng7voCPybNy7HRFBGZHXXFazLyURkMKpdr/blQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910348;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=039mNHPF4wf4TzrTox1hPLg5B7XOfQgAD7cyiQljzfE=;
	b=Dh3nxSIzO1fG9nxGlQOJhUNjoxNF7i8VqDO+K2PmTGqHdY7lDmqp1fxVGr0pgxnjQojO
	 eYImQOSwQYEHk/tgsSKb27+wV25ZHt39TbG70S2j5ffPa6fTWGK7XSDjIBiBiYZy5lSlV
	 6hmGkifNXDBK/ymZjN+tYYxvbXv0w4Lderm59ZD1YFJW4rVdlqmuchk/tBigcIwlRLyM0
	 3WXZO3Xik4rhLf6JecZUlgGRXyTtXFWD+sxGBjcYsRFv5gm91RwBcTtnRQ5dFucu25gdm
	 T8fLorjhnse7wpVa6yTdYR9BwuVwpSVBU0/V5GunzlDBWewGXbEsFv7ouWO8/znK+Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eEwtN3Vb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.37
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012037.outbound.protection.outlook.com [52.101.66.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26821606A32D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 13:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26821606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eEwtN3Vb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gYrGEf4TPtKLBuqGeZJoBTKdxgJJyo+moV2yl4h1dDxIpMdYY4yUbgi3+D4HBe4xtXNKKe8G23hoXIaplfDopsOZ6Cl5Ch/lCbrmmBtslwh+XZ7mYzs23z7VU3NBgQ1DZm5ReQgvxFqOOjlHOPNeEOoMdul3Br7i6Gm42wDMPBAAey6LueIHcZ0TgCc0Df+P879LQClAl9ch73ORttcm7aTnNNvFWRm38t6c1FlmytJlp1pV+fqGF0tjgiVLpns+NAWWBZ54gQ+POD5x88iNPE9Ar0libVA44nych2Cf2UWaYB+g4l+aOK0Ky+CvVx1YNGNLYg/MJOftnr5y61V2qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=039mNHPF4wf4TzrTox1hPLg5B7XOfQgAD7cyiQljzfE=;
 b=uAlrqC10LKint1z0yEd1WwrZc/7Uikv8SR/tzGDSIoeOGoi7kLvWMMR91YPyXfBZO7TNB3HsFd1HB66OKwhhwxeH6YImK8xsyyLmk9+bB31L79M9ukMpDvEZJWRmpnqqQn/unDbMHnmL6Zk0/6GEfW0UucK8rx/5p2ILNGUKJl2V7BQ/iWZXfeP/VnfYDXNFDWTUX9/lMcsQh7iqE2KALW6IxnC9fHXQ7dMODgSZLRHEVofP9YPmfFGbIBVSisMSzknMdfOxgpKfcaYpp1HqA75KxZ9TL/ychThljP8tNlAeQSWn2IMjTHpFWbYL0tZjPfQFhzH6fwIjxc8gzURT1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=mail.sdu.edu.cn smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=039mNHPF4wf4TzrTox1hPLg5B7XOfQgAD7cyiQljzfE=;
 b=eEwtN3VbxBlpN4M7EvG4sX5Aw0l+On4Ny13TRhBm/tn0Q1ZMXT6HB4peNljypGDXbRsXCX24eBW4BQ0h0k+rElbzmnZl9pDZIXua/Kr5MNQiUx3xOSxgSANzUk2lIAjZD9x5/8OPEy7N462CyFahLdRsPCDSCHQv8//6lNyFMK6cf6VGShBlyDS/wW4vPVOQWoaVhlXChFz5Iixb47iDMxykIPWQmwOf9d1YTg3+x6C83gqjhTZtDamPbW6UJX3+tdPpbqtM4wl8b2NQbVjwhfbd7o+nTdaalKuG+k0kRJe/p+osHiI31X/DNZD02gjQrBbBMvXrPtpH/yIM+yQc3A==
Received: from PA7P264CA0210.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:36d::16)
 by MI7PR10MB811180.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:290:103::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 13:45:41 +0000
Received: from MI3PEPF00008492.eurprd03.prod.outlook.com
 (2603:10a6:102:36d:cafe::5c) by PA7P264CA0210.outlook.office365.com
 (2603:10a6:102:36d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 13:45:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008492.mail.protection.outlook.com (10.167.240.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 13:45:40 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 14:46:50 +0100
Received: from [10.252.2.62] (10.252.2.62) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 14:45:38 +0100
Message-ID: <53ce3163-c321-4d61-a3bb-66cc63c3970b@foss.st.com>
Date: Thu, 10 Dec 2026 14:45:37 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] dmaengine: stm32-dma3: Unregister the OF DMA
 controller on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, <vkoul@kernel.org>
CC: <Frank.Li@kernel.org>, <florian.fainelli@broadcom.com>,
	<bcm-kernel-feedback-list@broadcom.com>, <ray.jui@broadcom.com>,
	<scott.branden@broadcom.com>, <daniel@zonque.org>,
	<haojian.zhuang@gmail.com>, <robert.jarzmik@free.fr>,
	<mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
	<dmaengine@vger.kernel.org>, <linux-rpi-kernel@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-stm32@st-md-mailman.stormreply.com>
References: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
 <20261210115256.122293-4-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261210115256.122293-4-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008492:EE_|MI7PR10MB811180:EE_
X-MS-Office365-Filtering-Correlation-Id: 62365960-b95f-458f-4863-08df56c3e0ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|376014|23010399003|1800799024|36860700016|4143699003|11063799006|261021121427099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	bOmUgLzbrts1maSkegXMfItoJAWbps8irBHwHJKMQzxbQyH3AnItUTEBkV2agYpZGen6QZf/d17huK9mVSLceQA+3At+HSvrnHoFKTW0YE2ByoL4Xc7mqB41kIxc58aJJMuMnJe+0jkEiB8HxO/4QwXf4+w5nqEfreceuKbctU3RsWqQOQFoBbHs9DpS7b0BeSW1tO+HR7ZsQzhOygtFqGgOW4WwwIPKxiO/USubLaElY0+yE9avhlzA/C4MIQXYb/qCaa70V7Fl2GpjBAE17AcnJZgl9tBZkUWq4x+tIqNQUXvmY7Osp9b4sGvDYf+lqp3/cUi7pNH4Xc+P7lylgZuqgIovVSgopgIl6RTmhmCEIcQoRD0gs8t3BPmM3aQ7vxCC5pP225Xk626p8FJsMdJn/3VrH7GvgiDT4roew9xqZiOeqmZzKXVWpN6qD8Z95lClrZIgQeLq9K4RBNb3htLKEJZgBLmygjxFtys3NjTeZM0YharKJr367nv15s6QOylNUdwPkxWeYFMWhynly4ei0+s3xaxtS3+TR+ML7rSB1mLEzOuZnXwx8e2CFv2//ZbNZwkPfCEieiTmswawHcdmZBc24hwisXgmBrj21tLePifPBpqeVy21e9mWWaOv8R3eOUt9rMiNIL6622x6S1qx57DKFf8S1XFol0IyzHPduRpnV6IjFe4upROHO/GKIOr4YgjhCKm+feDe08ze9g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BX28UDvSgk8p898q9byviv6gV/ECSBM1+9CiqCHdx91JXNorPewiZBP7A01T6PCfm+PwjD2VOROF/6sBzEdNvB0Y7fJHT4uQiEcdz4qhmp1WpMiRmYrnbSC14sRAyyAE0EaO2xiKAb6bC1Obh9LtaQhmh2MDOQZGtuakH42A49GV2EJoX8/2l+fsQmCTdolQ+pRIFwbu/9Hyx6Q3t1eApZmqowSPeMIpTQGEEh4PRRgGk5dGKgvWFpt6p0RuFmZnlLcxvjquV3AxMEe3DdCFN+jT6BwYwovx7PGwFzKX0qF8kzIe4hE2dywxpJE0skegm+YObeY6IBPW+f97Udufk7+sEaf1a6EoBQbBJsfRtKC8XpoFSaRODk+y8hDqU9e3TLxh5CumFnmqEYE/iw0+Bhvl98yHSmO/eVAiNdz4ZrBzNJWBckhdr+pC7FFXN5YI
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:45:40.1442
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62365960-b95f-458f-4863-08df56c3e0ed
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008492.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR10MB811180

On 12/10/26 12:52, Tian Xuechen wrote:
> The OF controller retains a pointer to the channel data after device
> removal. Unregister it before disabling runtime PM and releasing the
> managed DMA engine and channels.
> 
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
> 
> Fixes: f561ec8b2b33 ("dmaengine: Add STM32 DMA3 support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>   drivers/dma/stm32/stm32-dma3.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
> index 34d913b09453..2612f2134b28 100644
> --- a/drivers/dma/stm32/stm32-dma3.c
> +++ b/drivers/dma/stm32/stm32-dma3.c
> @@ -1921,6 +1921,7 @@ static int stm32_dma3_probe(struct platform_device *pdev)
>   
>   static void stm32_dma3_remove(struct platform_device *pdev)
>   {
> +	of_dma_controller_free(pdev->dev.of_node);
>   	pm_runtime_disable(&pdev->dev);
>   }
>   

The same patch was proposed and reviewed earlier: 
https://lore.kernel.org/all/avtyzyLz4Ak_RsLW@SMW015318/.

Moreover, there seems to be a mismatch between the commit author in the 
cover letter (Guangshuo Li) versus your name in the patch SoB.

Regards,
Amelie
