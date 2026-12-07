Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633270;
	b=x/U+qWwcqjTOm7bcqhKi6vtVhRTBl2iYYKizGdss1mYBLEf8+Ws2amsnXjIEw3CUe/d3
	 S6qOb/dwr1C3Y3gJcXl6hZwAfTVrGDY+tssTEg1yKheQ/vVi33hEPka6eZhO/VpqyWTlD
	 FTGo47PGxJNctrsJuEDHaI0mq5bRkLDwVIzv3Nl6Ci491Qgfxi2JtGtnKVFWznu2oAfL4
	 qHs304FC8hphLVFDTTxwP/UNNFITtmnn+rCdq3npseIdcjmHYGoVH/P66eGqnTQgTh73g
	 xoEaPYdflzCNu7MbcJYxbPsGK32LAIwh7cPmGfvKbzSHUTdVsLRaKekBoFlxzxv1iUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633270;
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
	bh=gfn8OgGdG+iIhIz1P9un2pnwDJ6nrLmLPNifh468mdU=;
	b=hw8jflBt/ys39Ed05RO69RrCsAFwZZ6156ZbW9AgsPBDC7KurojqplBPoUhoLNin0wRd
	 h9htDb3B5KPXs5yGlclgYIEz5nyhpaONBgtMvg8wLyn3HLF4sSwO4kMDJe/sVRiBaTw2m
	 /vA+8r7uJ1VPrL0wGn6GginQwUBWL1FSq4gutqty/64FpakAn9Pd9R+4kVwG8pctaPuY2
	 R8TN6sx291WLtVI+hU2z0maQdyQ59vZh3QsjUnS/Dhj0yLThHfC654AA06w2yaYkko0tP
	 GGdWui1FIHk5bi3j3bA9aDVaHZhpKCRRQDsjaMf3+fW/fnmyv/HR+NXMn/ZJ2pmADgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iki2syqr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.37
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012037.outbound.protection.outlook.com [52.101.66.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6158606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iki2syqr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q81k3zc7TGFtWh57yRj9LynNlxN53X4MQw8x8kks1NaoR5zw3N3fzJZIsKMX8yrY9f9jyzAZjDILzqIrAydZ9WaTsYBFq2pukVEa5SiBsOHHfPmURN34Q7PxDEyJyNoGL5mnDECVUN6+BO8VSjGD+oWqjp1jWjB7LBm2ZdyUtzdSg6AhzjAxPcOWFBaLWzH0C6QmBbLOuDIGji38d8IiDPjQBxqjtWlCrxnPurqsYcS4modDvUunkP7bxlCHsIc/NWKEDw+gXCwNnOBwJ1wG4V58UoZUipyvgkIo2FdOGZbGA3Bq1cVPrXkTNgAcja7XcgqkScZPzGNm/C7EQfE3Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gfn8OgGdG+iIhIz1P9un2pnwDJ6nrLmLPNifh468mdU=;
 b=M/z1WVFrZMenXjKXHgTUkdN8EJpCkLhKyOKijIotlr+gagXvodfHMLqolh44njiUuGNvqCEUNdXX+js/C27dS5R8f46i44p45NR4JUuUmyG4hc6dvnxLBSQCcykM1T16IrbSJz94zpqtYWoCJOSrJ9Q00dqIiCPgVSq/tEgK1jj9UARpKj5IgV0Bq5Bre9xQJAKZtzFmdA963yfNhgk4yM/jcuPLmq/ltZhI1bh29ElFO5hSrJTKRMcPIOvjDuKtrAMxs7uoanef6mp+pbLyJkMiSizOvbnxjN/PXWhIVRclst6bngLJnD/268PPVDjMp9z+xUgME/ZL0A92GtoXMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=mail.sdu.edu.cn smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gfn8OgGdG+iIhIz1P9un2pnwDJ6nrLmLPNifh468mdU=;
 b=iki2syqrgshfAUf4mNk8X+tlxzmEptYgPgtDw/8m3UvRhodPivAQ3h8G1srSb+dRhUiqzU3uKgeiYTF8D9cQzRHfujmPD4iVV2FwYAgHzJrrkpPLxAdCv58vWDksE/Y5NI57Oro+4XsiPFx/Wsy8F7AfkUJfwoNnFstF/vcwuf/tRad2JmD/WpbmG2gc97n07N7bqwNHblzfxFKOZDm7022WCQaMblcKIwjl+emU9nVZSipBFslA43Q5//4VH/KJ7hOBuUCkmOYcCFmOYdYFeoBolW7/A0qahbRM3WhG+CHg2uniClKLG9boJlXjyEqvvbtmTBJpte3KjIMng4/edQ==
Received: from FR0P281CA0184.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ab::7) by
 VI1PR10MB7755.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1cd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Mon, 7 Dec 2026
 08:47:41 +0000
Received: from ZR1PEPF0000E45E.eurprd04.prod.outlook.com
 (2603:10a6:d10:ab:cafe::aa) by FR0P281CA0184.outlook.office365.com
 (2603:10a6:d10:ab::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 08:47:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E45E.mail.protection.outlook.com (10.167.241.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 08:47:40 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:48:23 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:47:14 +0100
Message-ID: <4a1f1074-3ed2-4d40-93ea-a1c4898d6526@foss.st.com>
Date: Mon, 7 Dec 2026 09:47:14 +0100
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
Subject: Re: [PATCH v3 5/7] dmaengine: stm32: Disable manual bind and unbind
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, <vkoul@kernel.org>
CC: <Frank.Li@kernel.org>, <dmaengine@vger.kernel.org>,
	<mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
	<cedric.madianga@gmail.com>, <pierre-yves.mordret@st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45E:EE_|VI1PR10MB7755:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b5d8f75-c8c0-47e9-9acb-08df543ec0b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|11063799006|4143699003|22082099003|18002099003|261021121427099003|261021123027099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	mzJ7qxZ9IhXmSzg2kurWjwXL9anF2/5B5+43jDaZGtpK6jAshkxnySz767/WoHU3LitkxmrpcQjERQgTqrUXSfRGcbR3fQ/oxqEMp1csYkcEH6Kdjw+pxQOyuJYLqJ6nk9Hi0cXEzYJQjqO/ebtnj3LnXEZhkZmgKmejYoIwpIY1uKHmrJhBApqSz5mrq1xdQaGUtrB+Vf3PPMlPOFH02fphdlrzOqQoIOeeHq6z9BdGkf12I1WeuRorOsfk2X5pTJhPuNxOD7dH1UUEco5fngNz7kF2v+ULJClkFlz7f97VoL8ytcuuNBL/AwBpIpLa03clAw4dCM/UHNmwWEpPMZb/fAPMhUpG4GpXdEzbAMG9nTe36Re+zGiMN68obb10fZ2Ahp46mH8hd0864H5mAEAzia2nXzeY18y9LyNpT/3+HYasBGGqFAFAqWT/z+DZMF6Ig4diwkRdBYSRz1qarjG7drnlz9fw3rFcgNDJVIfmV1/2vQ9RvbwBYjpESZtHRe4zGFPsyP2ZSWfWYLdWwWxgTEODi8BX5oAg30unRBSTX0cLtfTEmeEFy4Xsf2Bnak5Y0EUqferzXdTZHKr3prJHwjAfpHdK9uHUkrZgBK4bFnSgCNzUiM+Dt6FDLH8usUPdzbfttQdy/Iz9lZ3zsg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YC3ftQy+lR/ooxpecIF8sRMm1rLnOwuu/9qXndLhp46y4zF3Cjt/GkjorSRnBjmoUtrSXT+Hv4xjZVCd/WeTivkgLDwwBis2hKq4ZZGH26dlOJ5adlNo3myPBWj9xfC7PL9/bXQXY4vzLc+XOr3gRYkq12LJ5oWmyJabgyPUgqbQz5NDqbe44gH4JByMYdNgFD2RhWtFOB2H42yJImXV9RtQVP+V9kg54pBFE6YxqWnkIGgtaRq06gnTxdv4DgEjY721zwnLeBe8eKShqgrz0BUJXZk6xDqMf5oLMn39iIb3WL6dFD93sGWd2zdUmU3MpShFa8aDbaYBaAjXz620LlqoimtiarSw4apptc/3NjmFXzKjB9um1+F5uZwjngtofAm/N3Q34Fsc9KAplrYuyhKj3rrKWBBQ1eAB7WsbdUO5a3okmxwhLj3M0CBoqQ1J
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:47:40.7366
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b5d8f75-c8c0-47e9-9acb-08df543ec0b5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E45E.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7755

On 12/4/26 13:16, Tian Xuechen wrote:
> STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
> and STM32 DMA and MDMA channels can be chained. The three built-in
> drivers are not designed to be unbound while those paths are in use.
> 
> Set suppress_bind_attrs on all three platform drivers to disable
> manual bind and unbind through sysfs.
> 
> Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
> Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>


Thank you for this patch.
I agree with Frank: it is not part of the initial series, whose purpose 
is "Manage DMA router registration", even though the cover letter was 
updated.
Anyway,
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

> ---
>   drivers/dma/stm32/stm32-dma.c    | 1 +
>   drivers/dma/stm32/stm32-dmamux.c | 1 +
>   drivers/dma/stm32/stm32-mdma.c   | 1 +
>   3 files changed, 3 insertions(+)
> 
> diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
> index 4688cebaf..f34e5e36f 100644
> --- a/drivers/dma/stm32/stm32-dma.c
> +++ b/drivers/dma/stm32/stm32-dma.c
> @@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
>   static struct platform_driver stm32_dma_driver = {
>   	.driver = {
>   		.name = "stm32-dma",
> +		.suppress_bind_attrs = true,
>   		.of_match_table = stm32_dma_of_match,
>   		.pm = &stm32_dma_pm_ops,
>   	},
> diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
> index 57318715d..b3cacd57b 100644
> --- a/drivers/dma/stm32/stm32-dmamux.c
> +++ b/drivers/dma/stm32/stm32-dmamux.c
> @@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
>   	.probe	= stm32_dmamux_probe,
>   	.driver = {
>   		.name = "stm32-dmamux",
> +		.suppress_bind_attrs = true,
>   		.of_match_table = stm32_dmamux_match,
>   		.pm = &stm32_dmamux_pm_ops,
>   	},
> diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
> index 04639e4b5..e2e638a1f 100644
> --- a/drivers/dma/stm32/stm32-mdma.c
> +++ b/drivers/dma/stm32/stm32-mdma.c
> @@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
>   	.probe = stm32_mdma_probe,
>   	.driver = {
>   		.name = "stm32-mdma",
> +		.suppress_bind_attrs = true,
>   		.of_match_table = stm32_mdma_of_match,
>   		.pm = &stm32_mdma_pm_ops,
>   	},

