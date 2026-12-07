Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632048;
	b=lUEjPYIXCfazpwkWRVZn9UX6C+T/f+J4sx7gmj8RGoOqtgGLo+0hUGCXyON/M+bkwBN0
	 9eIqwcJIpV6dZzL8d/qaOWjJqYGfDcV1egbwKG55QPIHp44+2f9xpSkund9zVoz4PEGsu
	 fCGoSmY5BZS6coSV1Pe/kDvcD4vKJ3RTtTdHqdFY3bxl17UeRckkedxwza5mX/0zj/HKz
	 cZYpI82eAF6I3QSujAk+exe1cfju/he9G4pzH4PnrrrqDB43WCAufNtgxMsORAn5wqLuQ
	 18KcMEs5hSoGUkc+f8ifcfbcRO/jAIky3HjdwHXnr4V30NzWMv0CsNV2hXvgvJBXGAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632048;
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
	bh=xLuGGCHLjfwE97Y7d8wHKXXpJWrdeaACsiOHI5Wgi3o=;
	b=tKjqP3X5XM13j+fzt6g7Omd2zEVfyvE+b26+EVw/0tZjzhNcCcH/9TM73oSN20vh8MS1
	 V7s1klTiW+E8YR1oLPV1hXe87Yo1zONYQ9b9/UFAF0hRlJVumHb0K1MVwQFaahD/XWj8h
	 yY5p4UMbMG15kpFJSxg4Az+Gyx5bu0MzMFCuaZh7gYsJpXaNzfT8LXK+Z9F6EXwYZfT0Q
	 VED0mCI8p9ic9xmHglBwTY1EsHwwN8l4nQEFbFsBE0Hs3KUdclZYJvAV64mrJ0K5x0zV5
	 3LwizU/IpXg08bdGpN2wteCAoZ1opT1hJT9HOvPhxdKob1+uH5FcBMflxQ2/mmsAlCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HZKBXkZU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.57
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010057.outbound.protection.outlook.com [52.101.69.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C885606A321
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C885606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HZKBXkZU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wl13A/x29cP4psX03247S3cdVlm3zgO0luwnXSJt49uYPRXY6SefLjWRbCRVuEaPCZ4lyVRMR2Kt/m1aWiNjYRwemsIc/Mma2FajWXVJdthsDO2IkhLqpixAR9JDzuVkOUVOTf7p1SPk0zU1VQypbVvVyzxNc5Ksdo2pOpGzQ294fCadIC1f6S1IprUU4CpBgc15CQ31jK1f3ayZF7akYlGT/TRnxaCw6k7CSztdlTPe13/wYaUTIy2vGi4dBNrdsgWqqBXSisy7RSsmMQcibBbROQSi4x4jjOx14JZ+H6l3neX7MNGaGAEVda0+i6Avo+YeuJ3ZR4B13deNSXY3JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xLuGGCHLjfwE97Y7d8wHKXXpJWrdeaACsiOHI5Wgi3o=;
 b=CAWqoNZ5UWpXSNddaJG7387QmjiwxBoVYOgi4+/f7ylTKhurFwPIZiCc6CDmp3Gz8FFAV5ohF5znJ4p0XY0yJIHPaGBCigxQj3hNLl/3z/o1FHiOYch1mqmwH8PtZXsl9Aygf09mgpnTg5XA5HVLHI7g54dB6GwnWpOn4iqs4Gf9D+HEMYI6rDeQCOEy/32WMxZbd4gWG5iUQx0+LH+MTXUoL3X/RSZ360Y3jq/HdiBfHT+JtBZX3fHdmhpdVIlZR/hsYDv1nDwADL+/9Of6oJppNgpZ4/IL7Omg16uE4QXeHC6RiAsiHXnamUH6i8297d82A7XNLvJ0bMCHRgO2uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=mail.sdu.edu.cn smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xLuGGCHLjfwE97Y7d8wHKXXpJWrdeaACsiOHI5Wgi3o=;
 b=HZKBXkZUp0ZSDbiLfSDgeEj/xk/6uPdmhUplfviXjIFQzVCe9vQeOBph9/0aPcQfc7Le3zspJJwUuR1lQVNCyTpTcXZH7XLXTScKYY73SOfBDh8cdTfELyiEe2qDB7jypM71KGLVo3dXKZsr/KWXtznFoOaTod/GWOdEdj/xxNLMNcvfxCUJJU9JJnG1oYzzbDOkobOXuUSFZ2gg3kxLrbM0iQiBschnN/2ZXg4ZTLtRgY6AhFhElDjjgVrZHhWe5TrpqsP/wu6LbhZjSxcndx9oh2T+M4qiEj0AsRHbRAENRS4JNX/f8Kywtg1zupOhdWkDP/1TLy97H83DgmdyRA==
Received: from DUZPR01CA0075.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::7) by MI9PR10MB992307.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:290:89::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 08:27:24 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:3c2:cafe::80) by DUZPR01CA0075.outlook.office365.com
 (2603:10a6:10:3c2::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 08:27:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 08:27:22 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:28:29 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:27:19 +0100
Message-ID: <c04018db-fa28-49be-a9ef-3449072c8a13@foss.st.com>
Date: Mon, 7 Dec 2026 09:27:20 +0100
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
Subject: Re: [PATCH v3 6/7] dmaengine: stm32-dmamux: Use managed DMA router
 registration
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, <vkoul@kernel.org>
CC: <Frank.Li@kernel.org>, <dmaengine@vger.kernel.org>,
	<mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
	<cedric.madianga@gmail.com>, <pierre-yves.mordret@st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-7-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261204121630.1720746-7-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F1:EE_|MI9PR10MB992307:EE_
X-MS-Office365-Filtering-Correlation-Id: d2eb53de-ef45-4255-4908-08df543beabc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Ax0+sTw02PwFYJ2xaINRKLEwkTjvU7Pjlr9croxFrh+RpyiijgCbuMtAdqXyIEPDWW/mR9lD5ZjPmJe4J0XEZ2A4Kq6xUmk5HFQzVyUTCk7gowF4oesMjmhyLC9nLyDoBAOKwGVnVm+BFzSUatfQfdXtXkFyj1mL8xouU12PK45iE8sr+FIQ5wHqCmsjjxKHwa63FeA0qcKELZkuHR3blZjwTxuFuejy0rkrNtmww5ViHRX8NusiSS6y3v18PceCp1TLkAoZ0OyS2BszxBG18hfM6NM7YEEXJdnIOMG49VfgCIFCblVZyVdvOFCmNV/DTDnP/NUt61+Ogs9Kfkn3VaGIWxJZAEFqJsUp0Epyyvorc87Sgv4U86jyVmXXH82OE5nWSeELl8vl2utF2DZ/6/YEaF3kkqrREsRV5V8PoQrRAGudkzmCNh0R+uax5xgw216jQqaj2tZnGhz2dkSO/lLZ+mxOw7eZeqGoz+ct5Y4f3vcB2roAwHU+P518L41/aEeqWUIYu9TA22GSvdz+E42hzmGkS5q0duao2V6SBgDsd/DmMo/KRj4WRXds+/mf80POZIgX6o9bFBf0/hT/7/eigFc1qlO9LIGENfT6cJBRY01Pwf17velx8knoDoWRD7qEeXULi3mxaVHPbSeBgaOiksxMbSNuiI0MvPZprTmhvbUvNdEsmG4XyqfYLAJyoD2Iqt3u4mONOgRO/Yzdfg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H/m4/RUU1/GFh6Dv8wGpjbJIEe8NlUVolqGFe/a1evN3tOglki2oAwKE+nm/P/SFooTDRFf9X9Fg2ZmyAFaVFyrfgUsyQoNqprb3BGOm9HPdQDAdqed9Vwb0GH0qxqwiDdlBHoVaZvLaIx8wy7RUhSjELcnzW4yD201M851wFaQdZi5tkZ36JLjeT58V2fuWi/iPOxnho6tEbe9sHlHMUt1tjYYkG9oPng1IC9Ujefr5F9hPWw2qdxlhSZy795r8yMI17kwz3zJQ9YhcBHogMxz3hPECh2+LFE6LSe/kaxLcnczOdjfdobe7A0Gd2r+aXKCNP6b69jGL0nTPWGP4yPnbUWztdhk3DOFyM0cdWt//E6qQC7IkpJ/6GHj12hBosHKT0SPXBL9duWBPZiK0L7Al2ZyB8chsBxu2td6O1Q0AlmuQ3yXAlv/thoUO17qL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:27:22.6717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d2eb53de-ef45-4255-4908-08df543beabc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR10MB992307

On 12/4/26 13:16, Tian Xuechen wrote:
> The STM32 DMAMUX registers an OF DMA router backed by managed driver
> data. The router entry can outlive that data when the device is
> detached.
> 
> Use devm_of_dma_router_register() to remove the entry before devres
> releases the router data. Keep the probe error unwind for runtime PM
> and clocks when registration fails.
> 
> Fixes: df7e762db5f6 ("dmaengine: Add STM32 DMAMUX driver")
> Cc: stable+noautosel@kernel.org # relies on new API
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

> ---
>   drivers/dma/stm32/stm32-dmamux.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
> index b3cacd57b..3cb9d4051 100644
> --- a/drivers/dma/stm32/stm32-dmamux.c
> +++ b/drivers/dma/stm32/stm32-dmamux.c
> @@ -290,8 +290,9 @@ static int stm32_dmamux_probe(struct platform_device *pdev)
>   
>   	pm_runtime_put(&pdev->dev);
>   
> -	ret = of_dma_router_register(node, stm32_dmamux_route_allocate,
> -				     &stm32_dmamux->dmarouter);
> +	ret = devm_of_dma_router_register(&pdev->dev, node,
> +					  stm32_dmamux_route_allocate,
> +					  &stm32_dmamux->dmarouter);
>   	if (ret)
>   		goto pm_disable;
>   

