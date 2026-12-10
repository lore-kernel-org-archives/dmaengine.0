Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900466;
	b=DsQ/DR23Y6CQ7lhos3N/gXmbvuQM+I56l/PGXrphN6XfAuzkNo7Vhd0bDkQyKMwDylRF
	 jUzByKVfj8ywqELpRxyyqRw2Nwa2P6XAnyBnNkrmWYCqOLpPYygWGR/JWlIGZtcE6Ac5C
	 bTpZAGzr7Qyk5173n6w6zwPJI/NTecr1ffji03GAVRD0Wp2lGR/XZQMKjyn0D5bN+Myhu
	 qLhfLrfafZROqQJCo0pA5Utpq8qTEvEovG7k9OI6IFC1msItbbMeJgYWuI88lSld0FcjY
	 hXUFFkrMVgl0qmLZjrylRx9urbaHvz1OrLQejMAGc9Fsy4MDuAxECN5uJJLc7LDFHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
	b=vWFS9gCYiSR/y8VhOsCPsnGmU78IqsyerdOPYuo8o+EPz292UGilSTcawea8rufwDnnw
	 8pqpaDqhWax9y9DwdQe0zbgsILnRVx8/bIkXXLtt9ipN3RSmhw1C0RdxQwHEIpivlVoKq
	 BYAsZ1Ylz+3R08xf1rhjhqIvTB1oPqx9BUZtaoh6gOAIimYpO2Q6GJEAwisVW8smAO6tJ
	 OaEQuBa6PF10IzHnii0gN4CLhJCDfsi2cWJQkTQUZC7JEXbhEw1Buy9mDLIGBXMncUdU1
	 P6Tt++/IQOn5JKsXP7M7CC/4PLf5d8QkIkIZjA+j/JKu3wtDw6vCEjjWRKZXGjXs7KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F02606A32F
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J04I3177839
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:01:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=; b=OzahCEwQHo9/XcbM
	ImGdg9NZsmPsO5t5JVqkhlBcjyaYXARCUEZT8VfUwOkuMHPcyPeroleJD4t1X7lx
	P250ju0K1UwodRfOSrHbrtgNQ60vOG1gjS6howcZBNQSYVpQvkHF4gY7y59/CDWp
	9jRIE2PTehP1KO6Hi5lHOV98yHyls78HjzG8KNP2r1748MV3ljtXopyokWxBlJUr
	7fjLtzLHRH8+NaV9xvXDzZBcPc9sMCah/Qj4O7ogw5UDAvaJ8Uu2vqjaUsQj5Qfs
	O7SurD2u+paFeLkSQuDvcAAYYjL8IKbDr1liwUp5ATVK8Cy9HvFPD2dJYA/0Qd6g
	dTuu4w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gt1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so4235301cf.3
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 03:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900463; x=1797505263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=WKgl+GoEiU4nB2BgWh3pDij1P7lYeJZqTlqeitZ2tr85yAK0CyuU3ovjQqFtaRK9Hx
         SfrgAiIosT0mN08Myajqlj1S+aPPuPW2E10xmIhBAa7MvaZhsSXknxVyh5CMZ8v0C35L
         KQavHetoEYvkL69QINtZniv6IH2ENx74tqujQso1W8nuLaiPaBY8SJwDbY5OrbceUmKB
         BrL78wd9DESuZQnocg3F6pcob7Dqp/lzZuISbRcFQ9cDDpWemuMgWmLraFQ5sXVVYmrL
         rY1mR7c6A8uBFqXnQu0Qwt6uCjujV+UC1Mh+uFCD/R8sZoa4rFUat3GZki7tjpbcaoXX
         EZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900463; x=1797505263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=wmqIncaKgDddD7rBVAVReDFuctUZKL5u/tqZ5QJs+98ixAIoBXwAifhLePOwyc4YSk
         p4YB3Gs3g+mmROYDT6Frmho+2w7Xf16iGH2ZaYFqKB3nOQxnB/bHxHu5eVZAB58h7wVL
         y3iz4on3VWa/LvxB+VyA6G2VgrUKQb3r4IM8awmu8eCR+NIiDLtLGEz1sHjazZf1/zfG
         dFQADi3TNaFRz7d1EsNzuiOpy2X2O3z46TsHAHxBl0n77n4LtfAz1AAMyHsGDkxwMxzu
         ym+N+bEvXKBXmMh4RHrJda1QYfHLRubeGafjnJ6M/V4Yb0/LPXzRn1fhH8Rjw6bRyHb2
         3x5w==
X-Forwarded-Encrypted: i=1; AL+hErGgvEcKgquuH1dXXRb9sDz3x5l0aJRqpB9hsxbIOBcIJIO9bMBbye+/S3ly5eH8Z31CDsQbHtsr+H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY1Fbagup4izDolzRaldKV+25osts1hN1j7sVXNVaTsAOihvwA
	DQp85fcvOw7v8iUQHOFj+13vyIfLWMd2/XmkY7RA/nwi4pgETUGZLDFVIteSntoBpJldsuYX0fy
	A0Jwf4Vo2ChXe5wJNGifZM/eYJkbGwDXJxZH36htMPElRhKq9loKH1r0UQMLFJUk=
X-Gm-Gg: AZFdTZdERkuevEpTh4LxCLlCf83IxnoeI9fxKyDgmuu7oRevxFZFOqyVpIUUL3JiLLT
	vb6f9KwinpIN5laqDMp7/idyzWn6VHe0aPTfwNLQ/wnd9A43U1PuutdJxVwAMGm6ZuqBeE0UU8W
	oCMDayLWWIISJDwo7icmC6cVouMxPYdyqySPLFW7Pbm3SRVs41D2Lhi++1cg1aEkYZoOmXThdFT
	zK85/8b6xh4JwtJfT+R2Lnft/sVSdxkARWzHLzVM10ArRpeNsEIyKNEVueULAWikpIWWOcR4afU
	FCwE/lhzbnyPYCLnr+7VvW5HAZg4OZqqfqdRzWoI0N82oBLyyLTJplzVYUiHc70izQKfqoJ3RKF
	2n0QtCKcKawFLepu2BoVGuK+pK/9+BnYvPuG+TUxGoEA7pF/CBCnIq4TKQtbIfEC8Cget3p4=
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655378885a.1.1796900463209;
        Thu, 10 Dec 2026 03:01:03 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655365785a.1.1796900462379;
        Thu, 10 Dec 2026 03:01:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm1642612a12.1.2026.12.10.03.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:01:00 -0800 (PST)
Message-ID: <c1a62cfc-4770-47a1-86e6-565699180645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:00:56 +0100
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
Subject: Re: [PATCH 04/16] dmaengine: qcom: bam_dma: add the IPA BAM
 configuration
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
        devicetree@vger.kernel.org, Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8670 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=U0ELG4yGjlUdYSH6GLEA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: p1lflkFVONwsjfmRMyNb7N5zJS29-JKD
X-Proofpoint-ORIG-GUID: p1lflkFVONwsjfmRMyNb7N5zJS29-JKD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXwdkpKWzHLa9Q
 qisTIOvJjcHGTeNDS0TBJhHoYeTdnCsD/RqVrmnjnLZDN+jL5ATJ1zSWgM+RzTIHyTxNcSKiT+w
 snanlPM8iOij12MHi7fMcZ8gWj3ImwJ3CsyNWiZZ3ZWhQtV1dM4m440bBJNJUN6ah2gAlny613Y
 bJYKSDo4tpGWNYG7kLeNNPNpZp9anOfkv89dWpwg+FkfUf1aD7f+1bxUqz6aLyp3wfpEDH/jtWF
 62ckA/2xEp68nBL/KaDwxYLtTQ9Erd2WC1Py60nbZRSAhYvNDHYgLzbv12jFXY5Bj0oECL4Gbnj
 +QG2nKnp7u/xr6lsszLU5dXPdEwqtr6zhrXb6WbuSqPigG25n12N/sDWlq9SrYFkQk7FB2dI/HN
 DqGxAAEeqJ6EGspPnsAa+gabHVGexfbS6W4dTkoZXPi46Fh1qvVH1k73SLWI5/e7hJLI4KmgNJk
 x8P/oKkRVt3fdHjmEog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX3sxYit1Qw9FN
 W0P9lLbSfKyzbgO2cjFRrspa9wXQ4O0aSsQipgsjAoo5ZhoNnaK9BvxnEwSz8BlByaCc1yCLOpS
 ZOW4S3rKTGM1okjPvvTKk1L8pvCWC6E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> IPA v2.x uses BAM as its DMA transport, with the IPA BAM instance
> configured the way the downstream SPS driver configures it: all
> workarounds except BAM_FULL_PIPE, no local clock gating, and no
> cache-miss error responses or cancelled-writeback messages.
> 
> Add a "qcom,ipa-bam" device tree property selecting that configuration,
> plus "qcom,event-threshold" and "qcom,desc-threshold" properties for

I've only skimmed through this briefly, but that sounds like something
that the DMA client should configure through some runtime API

Konrad
