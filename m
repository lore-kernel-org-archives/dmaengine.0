Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796111894;
	b=BEZNRM8lTOMxd5JgMV5AWJBBMGuBqdlLHfVMEMbgSHTCbHFjOmESZ8MVkp0wDViJT1Z8
	 anQnax71KUYLvyAYvBIPiK28BagxO3+hkVqeBw5JJfu6JTp2c/lYDoA6kTGpW7udPwOVB
	 2M/ulb/VrXsWMq7qjlHbsOM4GeJB5WPBbMcRMd+PmxpTtZdDMSqUbg6hON41WiFKtcLu8
	 J/sRWGEoo+I5m8kIy2z9WW740Lu2iGZfzXb69rYNxQt+DjCJ41sIeRf3fLYd792V5hGNy
	 U0MfVQ1GRIibdLXG3f+Xn1HblT564e87Zp8F6KEgWTiTGSGUWxARqOK8GdASRqk3d2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111894;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:CC:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=JJ8SZPcjOJDMHWg1j+UTVnn8caw0tlhkNZZPEkqLXvs=;
	b=vFK6FHhy0fvtix/KvPJjvjbL6mz7Evy780Aed776MeeqOeYnuy32maPJi+vptua5KA/a
	 pLiFoUVklTFVbAvIrD00IEGSkxM/X7FbWfVetY5yXRwJ8lQNaxtxpMG4XRVpjMuEVaMBE
	 eNyYOQzdfBakexjzMR627FcZhwrXXhSLYBLhUjK4ooz7cKBuOPSthEzYF9thjY7+o6dnH
	 q9KH9gp4csVB2W+QoTcSbM436h+JreBO+LmjwQ+cJlXl+rlg0Z13i5BO4Qncu0P91axyJ
	 IyH31ZuM1qEtT5250P4uxtnMhTEYcFMst7ssLg0j9RbBZVgDLsG0a3wZiqg84rcMi1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B4AXfEDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013063.outbound.protection.outlook.com [40.107.162.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70B9606A31A;
	Tue,  1 Dec 2026 07:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B4AXfEDd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hc80AEnn6bYjo1tc/82FpGJB9SsAJpOZuBfD18ums6iwur2oKoYNu2BgnZpXra6DESqr8KUyEil34yclWRPAl7rtEO0oxVbAyBRePNmhYoU2bNa7bCx8dBwJ0S6DB2jBpc5stDaNl/lzFDXawtzx+p88tFJ2qbQLo0/ml1DLG6eQ8xJeCtF4eyEQaZSbdSouZPY180O7Hw2KzRtkvrBl7aZg0IRGa69eWZ+5+gKUp8HuMbbfLggrgFZbO+LKcaW2OSvSgDx2O0vnFDjH8hnqlh6mvf8VUCZZhPtRvUl8dBdmV78rGf9PLKllaXd1ixhnCiSXb5TUux1Acb3sJNHCBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JJ8SZPcjOJDMHWg1j+UTVnn8caw0tlhkNZZPEkqLXvs=;
 b=nVWUYK15Pbx/UtqqAp+SrexQnNPvI/94zDetbLqkKGmhXtqyoA9wHlUSKcU60nfqqohB35P2X3Xe7bPCNZ/AU6zElUk08eXzzvonq7GCbicgHxHZ7tyPMnVO6DqtaGhoxsCM/wz6qL+fI+hoHn+BlrzQKrHJDEZlxLJsORV+3aj+WrEAvFPNjHo+Mq9opuVt4t7cDgXFdUZPIUxqZebFt2CLvQWsZCPHQ92bMFL2eYA1I31WhAb4/CywhX4MrPDrZhf5PdirNtkjd0xtttmvuM0xkuWRP9J1RZm8SH75BXVX4WR0cE0LCJ5ucUBGnAU6O6aCaY/9y0+5dWYwu2p6fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JJ8SZPcjOJDMHWg1j+UTVnn8caw0tlhkNZZPEkqLXvs=;
 b=B4AXfEDdjHSPMp2Jw66PngVLJ82Zus1R1fNOPsdJALnhWI26lORRpDrkw8ympYlRP2h2wMNZi503l/7MLY5fQyGkdTBG6jzVuR5OGPA5MPyUHxATjBSWlfHys5CojKKDqxoQjF6Jn//khFKif/GkuF0AWs1AGRUIddEl7lCypzY2lTMey4J9pMWjE3pJ5vOuVfCT7h4qmuYlG5dRHbIBaFNl4ylecGv/jxdJYWHpwSNy4rNaj24xJMo8sInTkn37Veo3ZmZMVSV9i1+azESurjf7t9JKfmnXlaRwEoK8gRLihhcy/JJ7siiLp1R/8kFWQRtG/rOw8kRWXlUvTdW2FQ==
Received: from DU6P191CA0047.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::12)
 by GVXPR10MB8664.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1de::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:58:09 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::5c) by DU6P191CA0047.outlook.office365.com
 (2603:10a6:10:53f::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 07:58:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 07:58:09 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 08:59:27 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 08:58:08 +0100
Message-ID: <ab6a5915-fe8f-4909-94cc-b0e464d58cd6@foss.st.com>
Date: Tue, 1 Dec 2026 08:58:07 +0100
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
Subject: Re: [Linux-stm32] [PATCH] dmaengine: stm32-dma: drop the runtime PM
 reference when suspend is refused
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
To: Cong Nguyen <congnt264@gmail.com>, Vinod Koul <vkoul@kernel.org>, "Xiangwu
 Lai" <laixiangwu@cmss.chinamobile.com>
CC: Frank Li <Frank.Li@kernel.org>, <dmaengine@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, <linux-kernel@vger.kernel.org>
References: <20261129171616.487312-1-congnt264@gmail.com>
 <93af3008-9ea4-4bbb-a90f-d2fc402e27f4@foss.st.com>
Content-Language: en-US
In-Reply-To: <93af3008-9ea4-4bbb-a90f-d2fc402e27f4@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|GVXPR10MB8664:EE_
X-MS-Office365-Filtering-Correlation-Id: ba1d9d7c-f189-4583-68be-08df4f80d722
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|11063799006|261009223027099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	RmS2Yi/+b71onrjNdnzSv4F8ynXZPofX8Lq1z9xRtCsZe5LUOIZNO6CVhozXS7MWeIzQkKsWNEkXxIq2/OJEbfa5ZslPI5tByu9OKcNpjiLmGDsJdx0+yK1GseF0j8b4k2awtgBMzMKjBOcwsC25I8v0qJ8SUU7i9+d//t8IxCCDWY+jEwhoAO1FSQpYHvgVw3M/GMOgu1Fj6wX+cDRllrNYGysKysgtPby4sGOCTxnAH0IPDdcMuI8b2aXiiW852iVczKAVbxM1km9p/tCb0HDS+eKSE5aWyLyRisr2l1j0Mp4uhniUVfq2dKLtwVadHAQG2XxGJY4d967HSd4RWe8CPZskjhmlSqpxoqN508CT2C3e7314IL//8hJoX5wOaySakSufoQqv2O8V8a+4RJq4zf8s8qjnFzoK8fkqwfFY2nzQCQBjHan7azm5zNQMfoJ6s/QgIW8jDX+Z+QIfrldzq458OEJQTe0p00W5dsTpuUrzrg9NoF3GTAbibD4GPPnhsXhXVuBDD0haoBQp3YzAVZ+em/PcusI4Ek/YfiWDxIvnHPvxQCK3a9QwWawkdtPA2HDqeEx+7nX9n7kLMj4y5RTGosmtLxe71Q47GS7efniaBU8xv2Sl1SRWkiNTnI0TpN5sqdh6ATL4RRCF84VGUfno2PmnqF6M1WyRj6w=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(11063799006)(261009223027099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FAz0vH9gBOaO3HIzlTwm0GaclxVbo33zRWIPdS00ibnWhA2iFXx/Kp0hDpK5eBRfnLSLuJY647UrBh1/sd2RlJzCwRFkBHqpa8d7IwynPG4zmZ0X8wbJtjApkMhpeoWWTRW4gRGwaa8Ow1yYYzS6bnT/WUuiezotKP8L9WwEnh2oewg2UtIiGz8RGBCU2ZD9xYzd+HAPZ/0OJMhuDyMEMfDUQy8f1lGpxHLNMQY0K4/cuaX53DDKLtCL2NtkksVg25AJQG9lRusAys9agMYflFPiHni4hIjgWILUgyzvz24NkHUj3x1SMYwJT4gay2egNlTUuUhSZxnIidpmKfOZPpuXfiXGsF6phiJp0wRN5HDrb3kpyoD4+jdvEiNJzYsQfPg7zabeNCrszZxbXxf84f6G1GsSljr+JvoQeei7Yeqylw5QTa1E2BMdolaTUaDh
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:58:09.2493
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba1d9d7c-f189-4583-68be-08df4f80d722
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8664

On 11/30/26 09:11, Amelie Delaunay wrote:
> Hi,
> 
> Thanks for your patch.
> 
> On 11/29/26 18:16, Cong Nguyen wrote:
>> stm32_dma_pm_suspend() returns -EBUSY when a channel is still enabled,
>> without dropping the runtime PM reference it took, so the controller
>> stays runtime resumed.
>>
>> Call pm_runtime_put_sync() before returning -EBUSY.
>>
>> Fixes: 05f8740a0e6f ("dmaengine: stm32-dma: add suspend/resume power 
>> management support")
>> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> 
> Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
>

Please disregard my previous review, this fix has already been pushed a 
month ago
by Xiangwu Lai and reviewed:
https://lore.kernel.org/all/20261102104108.794-1-laixiangwu@cmss.chinamobile.com/

Regards,
Amelie

>> ---
>>   drivers/dma/stm32/stm32-dma.c | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32- 
>> dma.c
>> index ba8121d37f51..5e1bf8cdedb3 100644
>> --- a/drivers/dma/stm32/stm32-dma.c
>> +++ b/drivers/dma/stm32/stm32-dma.c
>> @@ -1738,6 +1738,7 @@ static int stm32_dma_pm_suspend(struct device *dev)
>>           scr = stm32_dma_read(dmadev, STM32_DMA_SCR(id));
>>           if (scr & STM32_DMA_SCR_EN) {
>>               dev_warn(dev, "Suspend is prevented by Chan %i\n", id);
>> +            pm_runtime_put_sync(dev);
>>               return -EBUSY;
>>           }
>>       }
> 
> _______________________________________________
> Linux-stm32 mailing list
> Linux-stm32@st-md-mailman.stormreply.com
> https://st-md-mailman.stormreply.com/mailman/listinfo/linux-stm32

