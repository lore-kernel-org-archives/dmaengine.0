Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597285;
	b=qZ3F+JBzyOPcqnIGytjGOxYn1P03AC6Lse6eYJOG89TNfCDww6itT4lqGs+6O9khicKN
	 QiAZR9OFhRlumEvZwhmSlZG5lrDqNrAg48OjG7Chwlk8u58x9FRv+jStFRYZCgxshFiJs
	 ZL9nc/avIrQjZSzM07mOCSwg1g1bzInTpwoy7lrKeF89IwEcPa8wy4aKlXAi6BKCflqba
	 gLivU6Yp0DL2nXxOY30VccVsDXqBBrH3DF7ucyRYDSSvBAZ4FF3WA1pJ65jiltdzlMG0Z
	 N+QRtrMvz0TxdliA3peimukyloqjT3m2iMOa5rqpqJKQddC5Vbp6+WBQci/KI8271yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
	b=m2HbqFT/0bFfSBENgmuDQYiTA0Dno9Nhm1aWy5RDEDtZt6FwOK+BpuOFxe6SyfFhPJQW
	 ra171aGAYsvKqi2yiOADeqsdpV8T0BG28aWy0VAD7YvlEVoZlyGGTL3EjB0bl/rozJca+
	 9GoptegsUZgW7+N4brJnnNf0yIuDIZqDr47TZWo/bVnTTlb6djn4EYDTqDvd2f2E6Z99Q
	 bUJD4G/hEIDVdJvb4yj62bO8Tg5ycarFTDUZPcsQ/i3y1PWegm6uyEN2T9GP3bFvzqWH7
	 1gm8I1Q8RMEFZmzSnyAN6zP8zuHDD8qmPf6VUc0xRqN1Lz1YuEm1R4v5m/H/g+pFerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD0F606A689
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD0F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsNT2436752
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=; b=GALno3+pjbMgGPGB
	ARR7qy6yCHIw9iL4Lyu7rEaBZOR5JuTLd5SE2kHjHwmmCZuJcnXMxVU0WQAVN2vl
	5xRJKCY3tCefPw8ElC6opfjQPGPMtG4HQrRU1pAuXFkDvRUMniJbH7Gzi1DnpBN2
	hBgdlBw/XUbyzDvG0VXgghbL3mnoBSjuRX7iwWUv7l8PEndiruhRYbmSSEn1Pjj8
	s7Khj1CdBumj/LDiL5Kv2rqwA7S32XobXUhaog6pKmIFVytaQzh8bF5oo57yd6f/
	aBl5YyWxee+adHU/Y19dr60GQGLX2PWA++uS7DJa7m5Bx2jT+bW4VzwONVyVc0db
	SUcGeA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2mhe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921de0e4f44so4963186d6.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 04:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597283; x=1798202083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=jYXk4B5wUxi5WrsSnCif2jUEBqs9Izt83rskaR2gosgEVD/E5nKJNeWVkp5grTo2FN
         Ia+9qZV4tfvljrRFYAYiTbAfsEloAqW5AEpVFuvxjG74sSMHVNLY0mxGZlKUm/y437uQ
         LsjGtnJ90pdQsYUVaTr+QCuXFeLxbh+tSF2dyx8ZbcjQV0erCok5oZ1VeI6/mqnbVN5p
         5mBQ1wcrHedVNisRJwvXNpFqbwFYY8ESARPXW+ddUiEQleDDoaVeW7RWOlIvPoeSIAyc
         IL6C6IpO9V5sAMwABWDT7Bk/zsc86p33AC50iWcHG114M+D4VIA6E1L9+nJanyB6a3sL
         oK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597283; x=1798202083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=OBT85unYzdj0cej7sbQpanRY2eVJcbyZs0vFeGWztVqIh4EdcDeGtRSHEaRKlZTev3
         kg9sQ4Ahp6MPgbEGaUkVak0QopF8XgtOnn7MEczkj4aI5CBYzuI5Fqt9G6uWGPkCs/9Z
         P09lDMzI7Y+oDsP7/plOtwmvVdCTB06iouPgAQIRSssNScjbGqcOLBK9WmHlzKx8zI6+
         aA6DV4VJiYX43rSRcjI9Aze2rQfM9f8W0n2hIxtz9vuDdCvw1QDdjKYzcyA61sZxXcI1
         NEi+1CtbKuLfqr8H+j0mWtOrmrEpPMXzvxHqIl4gCldCraiaADqKLtO/SO1x3PX45C/y
         IZiA==
X-Forwarded-Encrypted: i=1; AL+hErFK+5wI6+jXsYNx71hlsJ6l+dcjpsHpW9REH3k+MNw/EV6RttfG8E+wJx46qHu6yephNCtcg8tdKi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB97UBiolbVjbgc3PcK/T6raH2gQSkYwJZkX1uBSHIo8Q0N+5m
	ka9HseOa9hEiNzh00PuWhsreLz/BitkLEOHBigkR+dM+JscQEUdZ48QoO+Y3inK8+8g9PDZyBBe
	0/eVSc9X+tqt+Utzk59fArBskhGksxT3xJ0kru2mbndezZUcw3KFMnLQ2XSt3e8E=
X-Gm-Gg: AZFdTZcN6q9o4jwtdW/iReBZb5hY0Sss5KOwgokcqu6MgpZJLosyJS2ur9PJmOBfqty
	l6K0MycT6cymSibPu3sB4lZDLdLUDeaqNKCu8RHBmjDI+UsYQxeqHC7mZDYrURCKYBWvU+ndgt7
	HwKI8jKvdxxT4MQiwyF4m5Kl31C110Xi2BuXJRJrm6bxlXwrD+NgFAvFVJ8QvdHP9ksAgxWmnod
	5fDMGGEAMGX6PdJnoYGGQhaO7YYQxpunbJPM6yDZprbpVi9bTYYM9m34e8ZHE12ziGlMResM9pV
	cKPXgfIXFjFmWfFyxbyzYTqHWtI1OgMfkJ3sYen91lqyTZtUU0SBLIQE77h+XMSpJGYlt4cV6XX
	Jl9vLllKNPdvynGsnVQnWlguC8VSSmCqpA1TWUSdGxoS5ogtR6kXk8SuzKlNr2zyVJQF76b/Yyf
	Y1aR9wkg==
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886128385a.5.1797597283359;
        Fri, 18 Dec 2026 04:34:43 -0800 (PST)
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886122185a.5.1797597282752;
        Fri, 18 Dec 2026 04:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm253910766b.80.2026.12.18.04.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:34:41 -0800 (PST)
Message-ID: <15569b91-685c-4f6e-a11a-b326890e33e0@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:34:38 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <xerikasxx@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vitalii Skorkin <nikroksm@mail.ru>
References: <20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com>
 <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b252864 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=mAKMas4A5tUi6cI__mwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXziwaJjHHm81O
 XjP2Yj0D1rfazsFfpC77IKX+FQ25pmGufg5kuZvM6VV3FMbrDba7qENBrNrjaZN7RKDtgof2HQa
 hCp3xN85D9v1/kPYn6Nqh/4a0nw0RiZgTlbB/p+Tm3g4gAtE+MGyxI20YvW+Expuvhh1DJODlCD
 6oM1IJfKxYnu0RLD/zkI8isUnCAQ1++DHkqmamAjaqQG5wN/Qk4sNi3Bgcl1sDBB/MvS/03hYpQ
 za39KXT83q7N8dQdDbJLDuGutLK+pvt16zRO7gftHug3Av+R9xFvZtn2M4wtaH0iksM0h3DcFIU
 uuFA1oBVWIR+Iv3W0hWi2uJDj6xxlWAqGtWOtteUTqFCygEe563l9jFW6BCNhgnn3zxGpTbddJo
 8MTOTsKwEKbY0n3zmhmBZ5+zEQZyg6Hz0UU1dbkAnJGTLZ3+nVWWAO72u6hD4cJTw7Cm1/ej0py
 IeDLL7GvPq19NIjzGbw==
X-Proofpoint-ORIG-GUID: _6E9ek44IHMFgzfd8cODnRZJv4Y-S2x0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXzJlu17d+LfgA
 rD43yx4RqHSsktSa0BOpgZWq1iElJQ+LLlsCO3K8e+wsdKCPK9fF/CTazfGcSeQi2zF6cDa90W5
 QvA2BSeWuAE6ZFQIr+WuGQy+KnXUQ/w=
X-Proofpoint-GUID: _6E9ek44IHMFgzfd8cODnRZJv4Y-S2x0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 11/12/26 1:23 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {
> +			compatible = "qcom,sc7180-gpi-dma", "qcom,sm6350-gpi-dma";
> +			reg = <0 0x00800000 0 0x60000>;
> +			interrupts = <GIC_SPI 244 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 245 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 246 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 248 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 252 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 253 IRQ_TYPE_LEVEL_HIGH>;

Please align the '<'s


> +			dma-channels = <10>;
> +			dma-channel-mask = <0x1f>;
> +			iommus = <&apps_smmu 0x56 0x0>;
> +			#dma-cells = <3>;
> +			status = "disabled";

You can keep it globally enabled

otherwise looks good

Konrad
