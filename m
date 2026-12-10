Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900718;
	b=RbPIvtO/Xq0eBsgkCFvvrfRTdtxiVepDMuN2rkybeXfVHul5ssey88Z771m/coPTw3gF
	 4n8rl6a3twhtBVtK4uJHdmyvBkoi+eAHoX5Eyyeq7VFE+cHRtIZh9yHbfKryeNrGjXiR0
	 1xsJR+BAFX5U98eiWwmCcSeoE1EBzIaVKzc/xgRR7iKXP8GbXRNtA/9oSCLDKbOdve07B
	 Kv96y/V+cLTRKZis8oe/zZm+8LHl9jMsjHC5SffY0X5hVgOM9JirhwqproQ69CccBb1LH
	 ZPBYGUnxqdAS5mbk3py+9By+yg62RC9/y/nQd3yh3bOoC9HaHdydnpYMWdNE+H4+EDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
	b=fhmJLnv0itXH6VcZNCPMwWJ13uYzKsjAvC432URYNzXrl4/pRAajMRGatKBH6mPkJfVV
	 xtyTjI3WV7acajsjq9umeRURc1vmKczeVwciPn7JCpMzUTyHVMznJrQCbz5ML8Yo6Szus
	 E8bpV089xjdDWePqMWdG218ZeO0P4CiF8Y8bBpJwsKiD72zziwe6doGx/GfS4keF/F/ee
	 68ZxqmulyU5Tp4gj1fj9r8MhZtqrurUaDtPMwDfLaGaTkwC+dUnEdbWo95uZMlWyRAK4h
	 85t0HLshCVJoMwzQhfRl0g2tpbTvP3wILDSK/OBrkML2G9lLqGg7gdzheZF3eyiCZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E778606A31D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E778606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDdj3900661
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=; b=C9DOFs97ggHHkfzo
	mOwZjfbKb5ZmUHDR7p1ngy2nqhKhgsBo3L2etIRBuMID+IEWi5btU12NqXC4Kaik
	8xnHyrYDiNG0f5HovEIBWdo2J1cj7GY/EMXDhL48kPkNXroDuVQPG9fOfnGwumBl
	rKVOdZSWQFtLl7ESY/D8NR0t0mmV1kPaNdnkB0t19Gqnxw5KVq8mG1E0ug8Vg4iV
	3W4gHM0cdTrLwGTtORyK/jY5H4VjSv6CssHXC7qWtLj+nhi5+wqzEcaBjT7bMsKa
	28/1AiieMxdjS5g7NWwJhfG2tyIvEcjNiaKnzS4lb7VW5avcL2Eth5aW9tsjGJAg
	DUF3aQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgsy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d3747ef323so62913137.2
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 03:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900716; x=1797505516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=AoCOhyzQAfKDzGkOGUJ1s1Ze3m+moBKCG1Qq/HLhyGHR9dEWlgh8N/iivWvjenbrd2
         rmTlJvVHQbjNGoWoZOWsRSVpzqUYssHub5dWyA6FNH3Vwc/66kMPced640ENfy7CB5VC
         g3AC8FnrvhS32MPOmmeZ5i9SDlswDGWkcAobTibhNd5bN7z+JalzlROOUAjzbr+ofG70
         cpRQDJ766g2JuT1uL17e68tOwqIzR3K+qUAaOg5lhQmOk9Bat9jkZFlmhgZzqrxvIsdQ
         q60yK+nD2D3AW7Np/Nn0odgdKo6JJNKvmGJTviqyNfomYwiWwacHK817f7uzOgFWZ001
         e76A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900716; x=1797505516;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=lrexQ7Mo77pAWAbJ3uSOImj3NVM7XWADNERj/+zZxRm1alifZJtrW9GRiHCuMfWKa9
         5WdlT7TrTsdKqdvcu9GNcXCHonNbQqBHzSbweJJDBXcF/+9mNIzXggrloCxJL7QX6jGq
         4TRhdYPkXbEix60Ttu/KNZt0HwdgxYFM9Y3MQ1vZZaIL4faIwj/OUZdUsXFtUEM85oHz
         f6iH6RsT3r/qtR3D9+nXkXRT0imJuFIyUrTMGUBn+bLYhvHiBCgCxavR3CWpHS8jXkQ4
         /ct+DrYmmXl7d1+qCBBMPOJWt5fGGPKtZ5u5l49y/wejAuoZz7nS+ODzy/FkVti82Z4K
         Yj0A==
X-Forwarded-Encrypted: i=1; AL+hErE2sE12tmcyT3aZZhjm8GnDkL79P8pWInIPwnkamNy0AnxKi39vMrwU5VjuzOgYTYUPDbcFTacPi30=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxq9DNSN3UAkNzBxXDFbKIvKr6XmZmmyfW5uEI3K7vj9DyhyVZ
	OvQ6Bc6wUayFKF30G5/DrPZxMsyUqqDeGOutE+YOPgKgIj+808z7RN/9whZ2gjjUOmMosK8d+6K
	VjCGUILQTjQ7O5xFFhHyiAoY+RwpsIr1hMDGJ7uXSageaPyhzmMrv6Q6RnIhHsOQ=
X-Gm-Gg: AZFdTZfU7rVY7oK7CHlMdBWXb7BHI5HGR0oRp4oJtiq90jO7yw+0Ax7vLDJtZb7XgBa
	LE1IglxccrDiuqW8f6Pl5vuf/DzNHvMd8f3Pza8TQR0E0dAovSNx36q7yN4J3QUvVeB6ZYhnGLy
	urTpjNYuJPNMh2U7jluc+nvzdWhzxmPcVkikLNqeFGo+lNQpwuGlUoJOoJmhF0t85EknsYvHyky
	9H5Dp7dU8QdKonrnbE3WIsqBQehJKFKu9lrURYXI6MgHcNk+MnZjPWBO4Adc8RHaE/xSRh02+eF
	h95fc4NnFXaq2+ER72RLPnp2ldGM48ACgmQ6DfEg1AZWp1bI/TW2mudB4Q4paWlwohzdhIAjI0d
	zaflvNIx1MQ6+uOlgBjOzhSDxkjNnEp/kdKWkxTM36vwKA7TUWcsV5tyQze8KAijsdMm+ngE=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778104137.0.1796900715839;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778073137.0.1796900715371;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643be1sm1652292a12.18.2026.12.10.03.05.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:14 -0800 (PST)
Message-ID: <9815cf23-313c-439f-b43d-f437d1e843d9@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:05:11 +0100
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
Subject: Re: [PATCH 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XrbJc7qeBcgNHrQtRB_87_GIzEiquDiX
X-Proofpoint-ORIG-GUID: XrbJc7qeBcgNHrQtRB_87_GIzEiquDiX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX40tU2DsM5vrI
 lweiOJaByzsMpA9P79d/UXpFCBojom63rvg48pKxEehg/1RzgCeYGR0/W8FzAGXWDFjxwpaQQGT
 Jh/B/FWc8Xnw1xrDNaKISpeuREEkZ7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX49kI8twLWK8q
 Mz/rI+2GO82CBUN0XQOmX+An0FLCmN1YUih5iq1nm1PJYpDk4wVfhscQvquWdfruAPnQ8eTsvld
 ATum4w0rnvXNnF6NLbxtE0B/cCg0AwQdG4Bec84WxXY5qOBUBG3QX9lVhMmX42E4DixYNUIzM9n
 J3JEjiGWkHnVN9p/QUBBlKWxE9xcHOigH5Z7TooIEm5MqxzVjxq5usDRnR33XcQaasoqa1rlN4c
 rBBbOdVejqlLSTupXTuDa9oCrKABPhym1bzTLIzoirl4zHKxOZIAlKEEBDBf3QIFc+flTqeJBjp
 ejpOkoGMRDUMVwsk7bDVW+Iv5bZG07DDcSS9TxO/3gnA1nE+JIwPalMY9Ih+tGgKEvIM6KKPGTV
 RWMAoAUg9yG06RtFbYnmpZ97TLT500KNFHGeq69wYauH63o9pccMubtABVJTRjGeASAWos0VFkq
 x4R6g51g4VZNZ7Tz5qA==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a876c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=OuZLqq7tAAAA:8 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA and BAM interrupts, clocks, interconnects,
> and the four AP BAM pipes.
> 
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  arch/arm64/boot/dts/qcom/sdm630.dtsi | 67 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> index 327a8049f707..62444d06acba 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -2324,6 +2324,73 @@ mmss_smmu: iommu@cd00000 {
>  			status = "disabled";
>  		};
>  
> +		ipa: ipa@147c0000 {
> +			compatible = "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
> +								/* or "qcom,msm8996-ipa" for v2.5 */
> +
> +			/*
> +			 * v2.x has no GSI, so only the IPA register and shared-memory
> +			 * regions are needed.  Split of the 0x47000-byte IPA block at
> +			 * 0x14780000 is illustrative -- verify against the SoC memory map.
> +			 */

Please tame your LLM's appetite for comments.

Highlighting such arch differences would be useful in the
individual commit messages, and perhaps in the dt-bindings
patch

Konrad
