Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843373;
	b=dcQm/2W3X4U0IGp/JJZos3uGCmw4hZKA4lryZFzUoGJjjIYr5c/RXGGjKLN4Nltk/+tJ
	 w+r4QUXmg40fPOAQPimHx+nEue0/bnEbpsNFJJfLMPdYxTQ361oly6aVGeVTzj1J7V/ag
	 j7Za0mGHC07nbAohHpHBoQ7UMq13RKW1fITcWejpra2e1hLSUJdXz0d6kHf1uMLyPphy3
	 UNmIPfyIVPnJeo56jQhqBRQ9X5EMep7KQQXq2544SESEuX4iggXIGHKOx3pkPIVpxE7Te
	 8M4bTFWpRwTcz7ANb6XbtodIyCU0EfhhG5k1qtltYpE8hsw5cxNY2+ioF+FkIqjzeVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843373;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
	b=i/Pt/QExicB2twEA/wiMlxZjPakYuziSK+GAqLf8ouUWin2busvAWFmrr8kcWG6uJ2Td
	 pqbxY0AEe/3YVSDzsOYItYckrN69HjwDsFxCPlBi0VyysFxdl3g6ZiFY9Jv7pFTn0upii
	 bDqIXPJAyAOZCuaDhut2DNYuJel45phMu+sOn2d8C7fmG97Jeua0/y/9rSp0GqAPGsqk0
	 rH0cUpp3olRXgp4tJsvekcYG8VqYaMxGAafTyW0pFmF1qPpf3rI/mXoFqVGLsiu52x764
	 t7lijC3+1zqFXH2EB46ocfoSa7wCNOeHI8GjOD39ujQNx9feBAwTqm5/5Lqel+1o5mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8fwEpZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb2E0BLM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000FE606A335
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000FE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8fwEpZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb2E0BLM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pCtd3784794
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 08:56:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=; b=Y8fwEpZvkEnRVwS5
	0cdObNBC/Oi4oEYrAo6Z+Zrz6l+dzZZPD5Zs2zCv3tcMJpgMo4va/K6o3YSqLhTz
	5vGxvN8mJgo+/r9L0eh+fqJbejgzmwlZCHmDHLp9rqLH+F0laHTrVcgaxzyR2Yhz
	Z57yIsFlaIcnJMBvIYwzcu7w79qFfkD3tYKj7kqaoahPPF9QYct1gTgsnwLZMZbi
	RnvMEMbCYM6tUI5zASUBI20Ceo2UsyJpjan7wLe0EVr1raY+Dt1UqEy8Q0tkJthd
	cQaqtsIk6L0ZnKdDUBqZIiWRpeP/rOUVkXho1G55mzqnbrd2zI83vNod/LDfKs8m
	xcRg5g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agfhg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 08:56:11 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f51aeea895so55966495ad.3
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 00:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843371; x=1798448171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
        b=Wb2E0BLMjNsd4THba7gMH4QOdad0XRZa/ERjuJ1hroFNnYBA/yMVNPta44/NPeI4Kt
         aA4CdKakWlP2YfqWa2gmLYW6nh7OMb+Nxa3hcPGvAlTwV3kUTCD7lTMWFgc77RLCaJNc
         Vnrlkzeh4Tu88/NarwUZ4AmrLGhdogswiDP+lDAVujT3b7gl6Cue3YKaPV7gzgACUvTE
         rYZgFy8otaz4WOxlJ01dT/b8vi4bZrS1FhwBFnws7RIpogrDNbYl70pI8ZrSelRW3PMl
         wYhK0yywDwWeTSM921arH4Og9PBd9F1epJXZn83GTAjEbdB4pLidf7VtYUvujJ+qlyRz
         2dZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843371; x=1798448171;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
        b=RHaIbUY/UyE0DbBJLCHs3w4n3vjj3WZh1qYk61h5JA+o7J3FuYr5QNBLaYi1kPjy0L
         VcEUQXt4IWwLCZXOxvyUNRMLjL+3/DqwjA/yiuF4flTifGMe+Ir6RMUPEMmXQcFS5YEf
         QGCadpCMtF1OCrQZLmQUQm2qhH792juL3GDMHthBCwJ8RT/Suqp72GgRPfLMNXIXFGdX
         rtLCPOeIMylyYZPE/F9p9g7Q3VDrnHq3fze3fkm8CcRtxn8jm0rO6qNTXnPoE4+CpEPr
         64XTfHHi3GoHM0coiw4REIM+2X/307iOIHMpx3mYGw94iWNel18CQoUKuaBmVrCucJfl
         WD6w==
X-Forwarded-Encrypted: i=1; AL+hErFdCtAP04aRioGpRvSH7ztLgSxku+bfmmM2YhOw4Exc4y8og6eRa65fAOX/aYeUMAfrv3i7kUsknh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHktjzoWq/8G9YE2ZxNLBo+uFceeQxvD62hW0INCCSMGvISW8Ry
	HC9WdwFljJDaNCf9AOMMRjLDaqqLvISFW9QWsFjrWuKSXxgBOMExGa7n4/3wfypGc85I+o6tihY
	3Xxg4kNxcbO8Id2Ibl17cYurrZkM9MLsOTpqITWTr/kLdjqa2izirXakHhwqQ8E4=
X-Gm-Gg: AZFdTZflYZ68lz/ZXBc7R4h036aztJaaG4XNjCkM7RKyC083XmvABX8lW+CLnwQL75Y
	T3/nqRnK9+tV1tmMxuktVsrxTWY2q3mdywgC81KxNmlMKGDQGqHe5xzwIvnYwEmvSN/7voT/9Z1
	fFOoWYmmR7kHNw8pXeWaqZPoEhblHGkQWcUslE00Yt/qiGVxG/rJ4yWiwvYr9zbZQF/hApMxPoy
	Hu66pqQpdWtqmDOHLZuyBTvPhIOFm4ANTOuozh50t0csiAjz43fBRZOi/ia7rxm/Ad8XYFG8J5S
	qTTkE6ViCwurIaRX3VLNmupaEVWJD4kLnp+btzw8EbDGuxpbkvKbqBzUr+MS+EbmTvCw37g4IM2
	T5Qcout3KXFVWGNrVh4NH99v85Ef6+iFn0fPfJr/rWBzhCMbs2uOmZtdz/cBaIN251yTgNQ0dWh
	2qDvNQN3dKW/cOqyHXXd/OrxEUh2sd4uMScyyySvEqQG4=
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr55330675ad.45.1797843370797;
        Mon, 21 Dec 2026 00:56:10 -0800 (PST)
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr55330365ad.45.1797843370304;
        Mon, 21 Dec 2026 00:56:10 -0800 (PST)
Received: from [10.133.33.203] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm18558125ad.36.2026.12.21.00.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:56:09 -0800 (PST)
Message-ID: <b791b1f9-634b-4344-a910-bc4b86b05e57@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:56:05 +0800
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
Subject: Re: [PATCH v3 4/9] crypto: qce: Configure Crypto6 before issuing data
 DMA
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
 <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
In-Reply-To: <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXyPttd3gllLUk
 mB2QC+wmliv2WiPrOS5MzSLCYTgFGdiHNlfaVcXfh37zIDX7D92oz9TifdXHqoGsfIkRdyEgCCL
 2o8wm8loHa2IUy/DAWo3yCXXn1DqGHY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX8FKjO2L7s36Z
 d+CuLwhRGf52f2XxfBqqSbMxZi+djT67QSeL1PbqB57MKpL00jEyt6rJGYIuYhkAehroBUQQ042
 pv+J2KyOUBvKDpw62BciC++dQikIgWFmmldv3l3xs6dTZFHm4JaZ4aYMj//34yZu2rLY5qAHPkI
 N5E/heXSpFF4b/zmQuypPBYB7hpPfr65bdy+YxsD1DeSp7RygR4RdSKq0cUFMRx/i32wSU1OX4k
 QvWmwU3OBDcb9Kz0pnfOeD+tvTt6fPRRgPRm2xQemCz/xlG6HDK33q1HqDpb6GvjlJR9lpi+nlm
 leapTKFwGJ02R9S8qfu4iI/jfMZ2nrEStaMin/SZ7+fTW6SS/wNjOydKbAcy1kRPybXC2EdXrwm
 Uls2T/MIOW4UaLZaHKEUu2//CdE6C/5gxX3vkhEJftQiGT6pKTXw4cf43dojl3kNpCcPr6/pIfS
 nUIae6oDxdJnZgeDbtQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28e9ab cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=XyCpHQS4vb-vp-5yXgEA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: cEZ8A9QwQ6ejuOOlTjH7ygrAXCKtKqgi
X-Proofpoint-ORIG-GUID: cEZ8A9QwQ6ejuOOlTjH7ygrAXCKtKqgi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024


On 12/15/2026 5:13 PM, Konrad Dybcio wrote:
> On 12/15/26 2:01 AM, Wenjia Zhang wrote:
>> Crypto6 requires initialized BAM pipes and programmed crypto registers
>> before data DMA is advertised. The existing request path advertises the
>> input and output descriptors before qce_start() programs the engine.
>> Changing only the data/configuration order still leaves the first pipe
>> initialization after the peripheral configuration.
> Does older hw tolerate this, i.e. can we make that the only code
> path?
>
> Konrad

|Thanks for raising this. The earlier QCS9100 tests used the existing 
Crypto5 ordering, so they do not establish that it tolerates the Crypto6 
sequence. The v4 candidate currently retains the version-specific 
ordering and has passed all eight automatic full QCE selftests on 
Kaanapali MTP (QCE 6.0.0). I am preparing a separate test image for 
QCS9100 (Crypto5) that uses the same startup sequence as Crypto6: enable 
the BAM pipe -> configure QCE -> issue the BAM data event I will run the 
full automatic QCE selftests with that sequence and report the results 
before proposing a unified startup path. The experiment will keep the 
tested Kaanapali behavior unchanged. Thanks, Wenjia|

