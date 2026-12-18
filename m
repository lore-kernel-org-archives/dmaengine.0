Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599824;
	b=tlV8zCcEggaHldCGzxlfHOcon+TJU8a5AGvyZxCeJO10RWuWAKdFMyyam8NuboNxY0A/
	 xbRb5MdCE6S2ZyBDnDLMxVSqpXyPM5vYXJjpECIrTHC8TjlJzYwSRuxaYbcDiV0e7PFkP
	 9nY+33FTdGcNgW5bTqLp13H/jjsYr+igDBfGUL3kFIH6HzosOZEjv5XNRacubLmfXkKGF
	 mofPw2hWs8T5It2/THnZr2p2XdkCMo6gbPP4fCcG0ixUaXafRt3m/r7A16CDj/MaV0rg0
	 oUbPSXZ5XT69B09Nft1WfDlbKBPtsloEThsuhcyqdZGfppu7pLt9Ebc5tlY+FT75MQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
	b=lgvvSqrlQgX/7uUBcOk5/fBTVXYiyp0Md1/jrQwnFNI7R0dBEmjrpLvropfbXRemkP2+
	 EPQ45EpemKAmYKPtoUiBuOZCLaS/CoaXNgZywQdXc6MgCLi9o1pEH9yRK2ngpk2v9JKx0
	 En6Pm6fLbKOWLdhauCiuUFK0gxVpNVg8ia6gzWu5Y+CTbmvBBKsk0sYT9eF8ZLQMGkYl6
	 lC70t0Zd/JxafBBfphTwVyUkdmel853SkjZTOOZH5Tj9U6HukB1yZuCGTddxwQEVQjkeW
	 t4cSEMEMVwAZoYCxne3gq6Bink4yJ3g98kRi07Y0CiRr7z6J65Nkb1u2Ms7DtcsOYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E346E606A336
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E346E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfoZ92454361
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1p43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so119592e0c.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=ds1PeqzXNzoc7B7K99T3+wSE4W7OoIIebUjLh49kKUAcH5BX/DiVHXhAu3nPkV/MIA
         l/nj9wDr5FzkFRNxVibL3FP0Yr4JlViNCMKDZPwsV2Me2IsDFslcsQMeYVxLkOxEtTCM
         VLwflfs+0V1+qblxHEeBlM83lMxKc1+t+rZ/YbXaUYh4oBFljIsI48y3PEExVEIGX+1Q
         NY/bF2BPC7xVjakfGSa71gb5wnKDAaGIeWPQWnc9BHusHjyjl2Z82bfoQ9ET0sRrNtpW
         OWbtkOWBecgznMkSZXd7jq3Y9Funxq5Yowd4TE7kQqmN1LqhBDsPyeTxiuS/NccJDiPk
         boUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=VOGWvnO3u7zrpPXX0G/j8cZvuqdDUZ3HgwPU+ueDEPFD5VtVyJ8h7NYKXB0JfU8QEx
         OrIICm55LmA8rNbq0OF2hmAYPjRSG42wHi0U8MGM+adERzs/2dlGYgURrZOX2PG0P6ne
         g2Xef59OFR4UhbvNAypj6Cvz4TQu780FK+iOCXyItFmPMCu2xb/SvQGfBGP+vynSvmSD
         u0LNCyCr3nutstunym/Gdb4z+ajifACicMICJWg0MNIh6RujTQxtKOKprBxZ5ShrKTw0
         NN0BkbDzF9mlPRuC39jmp2ATeRdaVADB/Q5qYs8+i5jHXyG8lI8noRXH3ocUtfXyHjL5
         9eEw==
X-Forwarded-Encrypted: i=1; AL+hErGLwE5r2Xp1+r4VQas+mbDr9ZMt3wRbb0ZOoZuTNBdHdil5O5SCjTMNuBstpSxVRa9uCYpQ6Hu6/ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQYd8jiHHjJmA8d3bWvVT6IrXW+aU3FuH0GbvR0hiXYFzr51kt
	IUUTE/O6WYTZ3hJU4UUkxIu25hSmOGkfQR6fqV4mMLagboz30QZcfUWDSRGrLQCycXFa6y0QvNd
	JwwmI8Mz1/6dFYOcp2cQqDE8y7M9F5JmF9VH9p83KCgEmGlKgFwhkZIOR4a77GVU=
X-Gm-Gg: AZFdTZfPMF22vX2d6cGiAxKqBG6ON5LDKm7opCbt+js/jFKcPBiqVgzwTgMD1gvxykg
	+RILowTJx1LUAHMisCoPtFzBxJfLpgckQBWpVBssQUQ5FQWekByClIu/Wlt96cZiAkyxbVIukvX
	PtpAdNJV5T484UzaEoN3csTwXNRtYghdEPcWKLtdc7AIYoGMoDoQMy6K0B5YyWpTPwM1NK47x8J
	Di6UbU2bWjzvsed2AIPC9JUzeuGk5I85Ch2Qa8dTsO9dz0pTJAw/tXYRzUEJmZ/OUHB7OYnY4lC
	uG+87Gth9hNjx3V78fr8klYtzl+YJeiNcOwrxSdqQy+DJups4ID7enSlhtALY2YwZl7Xp2bYBq3
	4cI1f0oDtlEw1RpSexQyx2wMzve5mSf8+8H9AYlknFf5VK7u7DpKmC59czvoaah6i/balR3S8pO
	MTbERUgA==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr633015e0c.2.1797599822078;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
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
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: s5kn3bdKpIxA5Apj6jVwNsu4fMIU7kKp
X-Proofpoint-ORIG-GUID: s5kn3bdKpIxA5Apj6jVwNsu4fMIU7kKp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX07jSi7GO0P02
 r62z0grto2cPu2rnsc1Y+qrrKVQw4/FKOiQzggfo0o7XsLl31AOUTSJrpb43PnDGJNym61PaS/8
 uvjPl3VOf9CUS+qEqvUtr6dvv/Jq97Sz3ucZjYTDV/fpLwMYkpyd9rwdmXy8UB0na3yxqqO0OME
 RiNeaZSlhw7X3Vm45Vf4rbQLlSxDNmhYewfgGKuxtf15QTBokBZDUCOYDxMdbt5VTn9wwxpStTF
 CshkvDCMZfyj/ALMZFtgul8fRH5KmdGvZ3w/21jQHmly11RRFyQ9eFqzXOFRjDDpoT5paJOLkoa
 WfDlrIm4YxredUkI3Pw5juWUbvMxo4j28I4NqU/tYVLIdbsdStetadRrbqScGhLWIMMk0fUd27s
 n+EGq8+Th0Gwaacc4ZPmq6C4ypWkncb9fnS69bx7KNBLXnf0EJsYMGoXugqDFwdHZQaZbddAHFE
 nZJv/WGA5Igp03sIXCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX7O0tJ7C3aB4D
 p5TIqSmJMHYbtwmz1pwPcXNtmc2RAP/b0JaOynp6fpvfm4mvlsHi/hydzxv1Sabv5Ep4OYbFe1k
 BmefFm8I19f/IrJ8aGdc+NUL2Bzfe1Q=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
