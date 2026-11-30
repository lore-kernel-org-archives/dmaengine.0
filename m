Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796026327;
	b=r/oWy4/K/2oLPbrCEKgQnz0Vk1UimypSu65giLvNaapupZEbGmAOkgscd24CYdrvJiUT
	 orThBqnsMeoauqP5mIGeHmJA91ijYZ2LH8j9bPthMSP0agghhz/NuR8L6BxAz++SmEOF1
	 zCWsN3AgMtUw5c1v1AoHfJSR8Jia+ePwi3FXpXW3GNA4dyrQ06OR7rELiZVIDhDlAodbP
	 Z798MX0m6qHX22tMCDWd7Mw9tV42PEvrySOe1Z9HMJuzdP8xGIncpmnUsSArefwpSFoCF
	 H7V7kK8Y51O3no9+LF3HNWsHmlhdhk+VHXnPEc0LNtIOr2YppV/F6yEHlcyYlft5K/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026327;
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
	bh=rTkjFWhlkxR4OfWqZswtriN10QcYEqMWgBijTIBYy2w=;
	b=WOVnFkensDUFx4MUYMW6cIIbfaeFai69yuAsoLcpjP9srLm1FK1AFP3x/Aw59YMlUc1t
	 UnRIQD7YlYLLSx8gTlTUzutlyUdaFwMPzQxikqlo3xAyONF/AE4ZQnnN+5gkwkhCo0V7p
	 nDbdJolwEM0klTkx4+OTMVPsDaFG6P/NrSsJGExKyooSpAs2GrhpR94QvV28Pku89ss82
	 oZ1Jha/yCrMMi+r02K7p/ZPx2fypTMKm3M5kFl/atPABT95j53IXzyg0ysmeLIWmfb4/r
	 ivaEP2l4X3QhMCNlyRjL7FFyOkX9Q3nVz3o8bUtjujJ8hZbO5TXnYU+0K694PkBEa5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="Jn+slt0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.52
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013052.outbound.protection.outlook.com [52.101.83.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2D7606A31C;
	Mon, 30 Nov 2026 08:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2D7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Jn+slt0/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fp2TrpaM+jvp+9Az83t0zhTLncAR1tQF+SyxO9i0QD6qi1XzPEQlQVWpdvBjPCUl8xuYGUlmcEQIkm9IiEn7ehvCS6+mHNWqaTQrK4GCYBpD7nXU3WX8qUc2YpzmblQVcx9NQZRfx4M58B9gpNPEYSxl/oyo5vGU8L/aI2W/8r1vPvP1ZRATH2kLkNfU/37kJ3o5VeK8V6XgP/5ucCbteaTyFmgUbLLadN1dhn84hxevHhqVZge3YIXfbpVFyTO7ByBzUezFIirhbXMPSpT9506OwqshUuMVeM8KB8bw624+DMybF2ZeKJgcX44Ee9vor22IxsLbUgJ3COMfSuGwRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rTkjFWhlkxR4OfWqZswtriN10QcYEqMWgBijTIBYy2w=;
 b=wp7dYTYNksFKk+diqBOxoc4Mta6FmjwkN0bKFCrQQ+njbb71/1CgloGjpF5ZFvx0zbPgzcYIxRCasxybWOsW+nAzKMyqy9ajfSX7V/sTrYVAxpKHml48xRmhan3XXXut08cKRUVFzB+EdkqF+4gOODTZhTL2xhPZ5amj0Kf1QoH3FH9VpAnxganPhvCW2YjeArzZky1/1/KeJpDC7IshcQJyGI6dhDSbSwc4nz+KTt3YAV/ldC0XIlh85SUAaoj25sWTXQYaG9m06eJoGvGBuRc3xRCrbE4xRJM8DEP/vfeny8vfv0LaT3zXFR98M0XlVJVXR4PTEDEt2VrumSMf7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rTkjFWhlkxR4OfWqZswtriN10QcYEqMWgBijTIBYy2w=;
 b=Jn+slt0/Zmp0yNMv0Vl8VXHQCqTcT7uI9HA8l1tI2cGKVMzsMoeQsvLHIKIz5GagQgUQNWTF1DI9CZmV7V7d4ipBfxDonkFZb88IIeNALXb8ZzLPEGbwhjmVtOHwqCJ1Zy9YNckfOzX8BbmTw2l3JAoW00WvgcbBjg//N4T07i+Fjk/kmmbr50PuDfvFZoD4/Zj2RT8fkg3Zs/2rYfuL9We7IdMJNYb2qd9OpcT6FIAYIfMRH6WJC4tJhQ1cAP53H2Qc3cAyYAqCjGIjkoA20h0XVhzrukTezt3XjtuwqGF4VbOC12faVfWEearAeg2rRAR5QYVyO1yu4020S/dwpA==
Received: from PR1P264CA0051.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2cb::12)
 by PA6PR10MB9599.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:51b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 08:12:01 +0000
Received: from ZR1PEPF0000E6B7.eurprd07.prod.outlook.com
 (2603:10a6:102:2cb:cafe::1e) by PR1P264CA0051.outlook.office365.com
 (2603:10a6:102:2cb::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 08:11:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E6B7.mail.protection.outlook.com (10.167.241.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:11:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 09:13:05 +0100
Received: from [10.252.23.167] (10.252.23.167) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 09:11:46 +0100
Message-ID: <93af3008-9ea4-4bbb-a90f-d2fc402e27f4@foss.st.com>
Date: Mon, 30 Nov 2026 09:11:45 +0100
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
Subject: Re: [PATCH] dmaengine: stm32-dma: drop the runtime PM reference when
 suspend is refused
To: Cong Nguyen <congnt264@gmail.com>, Vinod Koul <vkoul@kernel.org>
CC: Frank Li <Frank.Li@kernel.org>, <dmaengine@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, <linux-kernel@vger.kernel.org>
References: <20261129171616.487312-1-congnt264@gmail.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261129171616.487312-1-congnt264@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B7:EE_|PA6PR10MB9599:EE_
X-MS-Office365-Filtering-Correlation-Id: 428adeb8-71c9-4e02-ee0b-08df4eb99b67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	NZ9plFgOX/yupf7kZA57W7qa4kOZaPD+aq+HefmPNA9iBw0ZLlQiZzSIJkUx4OTT3TBzgDHyiqOlrTnqtywA//RY+LmdfXId/3x5b0BhLX/TVMiCkNTtQaSrWjJvuGV4nxfLRpNjuBNlyg2gKiBOugbJQzhWGz2molUZ6Gt8VTtYtU4thw5foMxg8fvBWiGuu+VljC/f2wPjm73c3lA1/OIGERxVWtgAr0YaDJ1c6kcSa6mIsxqnv4kZOVd8UiA/190MqvziLkSAwuShrD7WIQEFSfYqVpU3jAIoQP7DTEVmWLRFrCGMN67ctYym3WIc5+t1PP3TRm/7GuPPYjHHsUPeLXTsBj6zAsiwu7LhM5GCSBl60yFovssIs7JB5+cQRt/uQ62yDnnsBap9fJNjYUnWvOeGKQb+e/VUtdqcDW+otiZxdTOT4gYgIR5ANlNsRhxBgxBR8QBfj/xqqMBNGEW3WxF0bb1Fi67LBVt9g72XeJC5OeKu4k2puAuoU9DuOrAVLoXc9yk5zFNfFEt61oJ7/4+nppPds+xAaCR3M1d7umo2OLQpbdnxazetN5gYgqShHqkVURpWOBVkMXgyqOZ9F5/1HdpR4+g4GDMiRVE0gkh/GAfk5aNHP53aJU67QezVPFMpyRNLNuemH1i+20EyIIUCQLDWKV6I1osWj2rg9nCehjri3ShVQpT7GRmUXoHB7rxGWEzMdVXPGSS7EQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Cyt+qHfB7/4AntHjxpj/c+utVFIRSl68ccO+rMWBihn2l3Rng/x7BkWUaOOmkkKv2LfMmu5utP3dLfRZYIiLDd45mjc09sDmwyV5lG3IcDo0mAuujmeMSVgPRsRdvSYaFVnWNfHqE9EFA2p2RQ0xzsj5cIgZ75cSua3osCZUXE1kmNL0I1Na2yJ0sdmkLEHdd5LwC+j7Kg4IHWd8tONrCSkzeQ/gkCqtC60/OO4mkXi0cjmahb7JM9PJBUpSGaksOJ05AZLyHkoHusN4T7q1WfwzVuwbBPORhT9XVWL2mPvDx7rnQ1Ky2Cdr8xT4/KN9cvJhhsAo+plT7hjezbMOIXJ2yN4f1Ko8wJqicKv4jRrUCeeCk8vCo0Mrteh09s6TslK07u/j+8zH379Xm6HKXIxw4fLTaogk2WyRtb9sQWJSCiCjIBEfXtg//hcmk+//
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:11:59.2843
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 428adeb8-71c9-4e02-ee0b-08df4eb99b67
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B7.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR10MB9599

Hi,

Thanks for your patch.

On 11/29/26 18:16, Cong Nguyen wrote:
> stm32_dma_pm_suspend() returns -EBUSY when a channel is still enabled,
> without dropping the runtime PM reference it took, so the controller
> stays runtime resumed.
> 
> Call pm_runtime_put_sync() before returning -EBUSY.
> 
> Fixes: 05f8740a0e6f ("dmaengine: stm32-dma: add suspend/resume power management support")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

> ---
>   drivers/dma/stm32/stm32-dma.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
> index ba8121d37f51..5e1bf8cdedb3 100644
> --- a/drivers/dma/stm32/stm32-dma.c
> +++ b/drivers/dma/stm32/stm32-dma.c
> @@ -1738,6 +1738,7 @@ static int stm32_dma_pm_suspend(struct device *dev)
>   		scr = stm32_dma_read(dmadev, STM32_DMA_SCR(id));
>   		if (scr & STM32_DMA_SCR_EN) {
>   			dev_warn(dev, "Suspend is prevented by Chan %i\n", id);
> +			pm_runtime_put_sync(dev);
>   			return -EBUSY;
>   		}
>   	}

