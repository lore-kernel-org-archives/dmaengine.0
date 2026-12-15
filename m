Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326043;
	b=Mv5KC0kSBpNbhKwFTMPSdYWQeSYm+aBtc0os81NTrbRAvOyJhJFexbOebCqiFuIbv0bN
	 74mDm4mN/Rw8HkT8iD/0K1H2EiqEqMs18HXjmugY4se+RdC9G5AnEaB3kYubVgABsdfVx
	 KZDFAQLNDxH0WvBht8SgLhYa08gXqhAOT4cnNEhxn0OeauFy1AeEKZWnStMSOQL1VDpTo
	 SCmc/1a/7pyroRwuTCIZ7U6NAHbNaAzBM2h360GYZUwrII4AozorE+Fo2PV01Gy/HtnWu
	 s1Wl1WS2LE82P/5fnukmZLq2aPhoRYsOAditj15KgXorq3+wTxvBfotFy3jFGrOS5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
	b=YQLi+bX24BtrYvVjRBzs5USSx+hBhi4LFYOW6OvWEpWHhE8o7UXF0fx8ym9kejb4p+Xv
	 yWfBU9VUbxOXhP3Vumosel8Kp8+i3pqRlLZjx/pLDniJsNK7qnb4znXCyKWUq3hXoYumR
	 squL7lmQmj14GwvJKUNdbLyiy/C7sw6EhStprbudyWfRRmNDcvzyhPLCmtp9F+/lpojqu
	 59MZWLZ1o+B4bSnTnSmG2fEZot1cU0Ztm3pCmg1IFA3XrMcJUBIbh325XSTGtI6hw/UkO
	 pW7TCdFlZujkC/GrfJ/yAafQaU2GjB1aJJDHCSePiRbZ8PP4RMKJZpVBEZHbWd5JAQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NC/e+mh3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSQrzqII;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE621606A32E
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE621606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NC/e+mh3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSQrzqII
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xpme2763110
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:14:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=; b=NC/e+mh31WqBJsfY
	QWkFYlMtO4im16ml5lsG8QiKhGtKHwz083N2QInHfMOGf9VcBIcgVjDCV1RGDFRL
	0xhx3HuOtmWPHmSBfEzX1sCV8MvOpRINbrnWwfdreFMRE0t/j7ocme5xSjMIg4zg
	DGMAFpt98c68FyItLT9BMskWqYmgv0f3onYOoZbnWDgSKvtMXr5YlSxOZAwsF6Rh
	OsTPJwGQDoW3OPTdv60wODh0rDvcKKwgeNtI/SlDs91lTLMDHCM/UISqOsIq9Ixb
	fKnMxrPv/UcHz1XBekJrlfxB/ZN3u4AF50NJrB64KUl8/1uuMTXmC30vEyNmydpx
	8S858w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sacgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:14:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so598381cf.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326041; x=1797930841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
        b=gSQrzqII9xLILuF21FpuO9q1Ekz6KJ+xjsmDOW4hV2jOT7FKB2Uzhh9dsGqkoVEtbl
         acRS1qxPXzOw3cB2I/QEr+JrjH7t1A/vfSyzVWgqjFYa233yB526DhGf1i5j6gLJb5aE
         O+vdT0aQ7uh9U/Pt4UdKewRg7zh+gWlDyfKJmVvvjEIVCFZ4RwgSFIWRclNge5MpuONe
         KJntVPZ6kva+vrfWSKXnIsiZZQH7qXRsD0IUErL/3cw15q3ScLWLoCIL2V51h91m2/b/
         Kk3Doms93mML3KkKXm9WaWbklxLGjHNPTmtOEPxeIOdQWOQY66UF0LEzD+mMSzc4rAyU
         gLGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326041; x=1797930841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
        b=aD0eHEttyXhn4b+3eBNZRkXpwlXabxVzv/8GlSYpGdOpbc4jOXkoOMPVec9Qq7JXph
         iTiFnoLYvM3hRNFBWIXJ+fig+pJPsyiCMtG8rweHZeMUK0ic30UdxUal/hXi7p3Z4/qC
         s2JSFAqVLcFiFGmCZqRXE02A/SJLmDeDn/7vHNAhEAzEy5EJlemOINPwFfvspO30MF5M
         u9rNG0XjyPxrL+8N7L0/POEh/JL4jlDvhiMH2mfohYAJGxeCD0OkPLlLxI2Bka61dQMP
         yCaYdCuivkFsUIc4jFrB1nC5p42E/HJcm3c/BbSUJ9Oxq7UUZyofVqw4Yqm7GoWi4Dyk
         ZkJg==
X-Forwarded-Encrypted: i=1; AL+hErFL4UbZTP8xJpVWJ4Ekxer9dDSdHr0/F25aoUW6I5PNbBlMMK1g2lRzjSrHyuMpdNpolfg8P7fmTvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X6vJtFeKPWJz99euojVaPEmRwe5YeqE7kSLaMD4ieSaX8rpVh
	4X3aVx4kGH0yvUQ1q4wPvt5LUCeAst1KRIPzaaqW6HyZ9BodGdeNPw0Mox4/VEvLWFYZq0SWV1g
	MERVtHkIYcihd4RfJb24TL10pzQKs0BY1PCcdlMz1waJ6w9MXp8JStoCPKkai2yE=
X-Gm-Gg: AZFdTZdyZAWpPzAkFKJHQC10RrBTuvGmUwQeCH4Ayjzg7/GkqAcmGtI+yAhJuAi0M6A
	1+StPsDqyIx+3HDfrP6OpPjanDrKmD6DaJ61wt+LPbsBzREZ/kqels/o+xCGl0lwiuHcqKFAdfY
	WdY/OLWnaUo0s3ZD2MbwfblXpKitNOc1wB1NsapTkjf44dT2QoG7V+AVBmMC25/9mPmG96BPcxX
	9zB+RMENKbRsgNZOZvTkLTgALBcJZosbB9Zt0WHwaE1awtCg3iBw9jYMTa4PCB2kFTVLc5R9isG
	gtObMd2WXeDprxTEkKFfBQAhXKLsvgtEpxaNMUJ+fPt+xBprPSFDBcOVoRSzDNX9dIkSLfETQpH
	WhqmaiYnvbhgspzbw1N/TCw2Cpc0YWFo3q/83Xctv+VQQfiDE4Nk8q6x9GqJ63VNBFSpbLYk=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr192673721cf.5.1797326040937;
        Tue, 15 Dec 2026 01:14:00 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr192673331cf.5.1797326040494;
        Tue, 15 Dec 2026 01:14:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm490652a12.28.2026.12.15.01.13.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:13:58 -0800 (PST)
Message-ID: <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:13:56 +0100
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
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX5mGeqXuamdne
 Mzu3m3MOx35He3Yh0ZbjxRMfTFvokKiKmb+hdbRFAbvZatmMKpp7yQl9FRVqDJN5K3qe/t8YKHp
 FcMkqsAxo+sG1L+nQ4bSozDh5kQTg2U=
X-Proofpoint-GUID: Fer87BpUf5MW5besjcHG0KNF5Q9stF1w
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2104d9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=0eceOP_0dnPHnxLJ_okA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Fer87BpUf5MW5besjcHG0KNF5Q9stF1w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX28MmK6pqIN5q
 AgXmI/tTU/S1WU4YA7j+QPbrHPl/+6GwqMELqOyUaJW5DTOd4yyqXuIJd5YsYdnEhWHXUyGJv9g
 VFBHZFiAE4UVhES9UcA3mil/aIi/LRi/+e0o0ls38/hcwjC5wGm+N8b04eNKPaaW9NN28/XwLrZ
 Ko4TENpomCj0yf26OQ/+g39FPkJF5yV+OTl2Qmofac5VR1tjEGaCKjm329UHB1aI6GCf5SE7tn2
 QNSLtQXXmAss4IlE19kedUYbvbOOlhcDLS+iOXADYkbrEBfjk5aZu7ftjlhDWVWtzFAvy2zLhm9
 ttI9yoc9eSFmViZmcaZQcDNkYPSaxjtC9hVHsUKR6Sldl+5EbWQ/aEuH5qwf0/Ebqi0/iSWg0fY
 X+Z1kbke9T6a/HMNpd8WPIjqh+vepHAkDJM6i7nLCeVLkwDIGKIyfxto7WBqFkxk6/iCHJSq5WP
 eeRIZ4XM7mtZu/lpyzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/15/26 2:01 AM, Wenjia Zhang wrote:
> Crypto6 requires initialized BAM pipes and programmed crypto registers
> before data DMA is advertised. The existing request path advertises the
> input and output descriptors before qce_start() programs the engine.
> Changing only the data/configuration order still leaves the first pipe
> initialization after the peripheral configuration.

Does older hw tolerate this, i.e. can we make that the only code
path?

Konrad
