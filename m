Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601743;
	b=iEEB4mooyCDzXyB6acg8QzEuaBt4ZAiI/MmGVJm6zINlW47BQ9RuTEJ1k+Gv5rdtqbM1
	 TstoQneP8Jlvijw3tydTmkdSYDFqa9B+N6PuezZusi3Z1kuNNMVjM1IGun88IkAEAQ1bB
	 TlXgXnSr1IDex/z1xq3KQvM/JnooiuCg2BDTDvWK3JYcEjXjeg+7eI1+rpsbs9BC5eWFZ
	 dgpHVU0kXnzX6bnpzYQHYDhtuZLegRgYPh4mqQuq7xErGpQLTPNvBTar+yHIth6exmHfz
	 foryAuqYQPE8xCDVA5awl0mzr8OsORmEuRwFmEmYSArU51s7JqyVhEgmRhc/pYowSXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
	b=d9lky5vocke5oLgM85v3wrhsDG85wrF35syHS1cIrv1QMrgPD/CzknGGpwEvqEux7jTS
	 MOcGEJmbuQL0Uizvy4ribxVwfWMSr1fWPVxmgm5zRPuv7DH/2wZlxqquruKyA7kZJBcMH
	 d+Xk1j9NF/FU9qtILLBeWbx0/Y026TEb+ys9tfE9HQ/WZLNZBd9KNd3RHXUDsoCU3nYLy
	 CYsVwkGztHlAlpkio10CY2tBfkC1JO/sDzDZeuX9CBxX16Cnp/fGF2EbjK5FyG62KTiyT
	 3T2ww2WE2gJtFN5bDlB45WPaZKc6lEZWyGiEOqwtG8+/K0V2mZvatgZwpRmSQv90rmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ABD606A331
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ABD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdYo471305
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=; b=eLZtHLaV4IEDdv44
	IWaeTf1Sik5ukKX4iRo318R9dElJVhHtGJJjMN1MiJfqpBmamG8c0fcyknFUZ+Nx
	2GOZsjZNnqQTx/lbAuOgTRxxOO1Bayr4Dxf1evd4QyTdTOaipJCZh0Wq/tKyh+3n
	H45yUZpiBIvp10U2OdForMgKN4K/YhNROKphlY60AWp3bmnvwRwPjo2VY9HR+bqc
	I/Hxqpr6POhpk8EtaCrHoGZLIRYEduVSx0gA2u0ZVosE0sbfyZmvAjRZIzVeWwi/
	Eu3/3KDp6WOSAJrB/S7mZ36rGikcrJ3L97VwSHfUrPBp8D7e+dBu5kjwXXxXjvGs
	yluFcw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa7ya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a19edb7931so28966241.2
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601740; x=1798206540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=jHOYPOm0+rfKtYH2Y7QhMo20h63+N7wXGjE/DcvvPDPfQ9kBUZG4D3hszt5WZBIvb4
         NAt42VWTHjv7LEBQZrZxNjUqE4PbhwcuBgTLOP69e6NmMkrJhij1+s1TRXoaUjyGgVa1
         Ib+W/hBpIto3eKv3wNM9+ERVqyl/SHGhrdLOjgmn/oWM81CHvugf/mtB1OiY0OwY+8WG
         24wwtrMqVX3eLgdWS3NOJYMNrRC8EAevoJDZZaKr+NgYcnsU9qXLKBlQRYL6gx2wlwFT
         aNjgnS/9+zFmQ/Of+h0xtvKsKzhb8jwrcS1iUWeN0K7OeByREBX6BP2RskkJfb1+2s/H
         /onQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601740; x=1798206540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=FfGQvWj2JYkTuLruqhpwmqwegA2lTLifozqJO/Cuasbhki/soTUq78dfBrPKJnm5pJ
         ZM+XoYPKOGHEpWKFE+JN+vJG2uYOG1fFVJ0e01qs4HIuMkVsx9yNmojEBm4W99MWhbff
         aH1d3+RLv+A0BftYZWbg517Zq3kEGh52tEv3zv5V53RbG5HPb7z2jrvD60zQpbGqByyP
         hAnH6mrVVdwgAxxz/MTvOvXHup26CM6ENh2TyC7UdfYnYugRmd/h1rreeUB86kaoDdjH
         4wQBJxmAEpqny8CoELQ2dg8++iDKU+9djNzFwQnWC3ioR972P0CNf/82jn3FJ+ycQdlw
         CgBg==
X-Forwarded-Encrypted: i=1; AL+hErFp7JlDWRa/Jn1yDdWApfOsFybOvfyUm273gl0VRK3l2/lffXGmEh1M1zp63LfIGXPwr29twnjX88I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJHTB4JLBJqqJhKZlrW3cs01CAtwtatdVf7wsQkzUvuE36FJwc
	TOJ6DMeZUYocS3lqgOQ3fakS4z2OgrqzQY7Kj3mJx84Fvn9sZPfkzRFX9KbgvRqL7i0GH/PrB2K
	9x3l9s4v0L7FF8uBTWJ24z5oLVp3dT5nb86S6TEuXgeYQTPFrH8N6RoruUolrwk0=
X-Gm-Gg: AZFdTZf7Xp2Owp7Eb2wmyQWBf3aoNScLJ1yVt/QpEEB3UKZQHpRyf4kt6lCcDS5uB6l
	sPjLY0eGwE7OkjW+tm7szNe+p61rE7OxNcqzfRopbhMgLrhU7zs2ioVDlSmC9tgzsKtwluO7jNa
	t+I6VjSx1V/sqylRqYx3ZlKSSb3CAZUN+9d/Eav2Fq2IpcauppFy8WnsgBB/LnpGzgbM7XCKmoV
	GAcUfXnZngnmdV4L8fVyjISNci9M3rstFIALJ74b+8oWNXYgD2BGQFpNdZ+3yuStf1LU2TZLHC/
	7c6OR26nt2rFmxtRDsuCxkHlQoecRNMvHzA/42ZnY3frZ547QPhN/pfFPoeO4fWk5F8lbhCyOoY
	mQd0yLehV+4d0a6aKr19wCf73vGdCyTuiUFNTq/3ZIbbxES5T8lo8D2mz9OZj16xairj1Tne3ig
	Zxw3kldw==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794577e0c.1.1797601740436;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794567e0c.1.1797601740001;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm264460466b.25.2026.12.18.05.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:48:59 -0800 (PST)
Message-ID: <6d04d81d-55ea-4493-92fc-c100218d8cbf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:48:57 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <erikas99876@gmail.com>, Vinod Koul <vkoul@kernel.org>,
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
        Erikas Bitovtas <xerikasxx@gmail.com>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
 <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX8pzaFF858VBO
 05OunlHDPRXiYjEcM8k/Mxk8V33Ln1q6Reqh2d4uKrjw3ByJOq1Jm+xRP1JZ8jYHWa4yIZy1cab
 ck9QoKgCcjUb1O7YM+x/OaFdygyShvE=
X-Proofpoint-GUID: nK0RpUcs_Lq5MAq8844uqrwvmWcrhwrh
X-Proofpoint-ORIG-GUID: nK0RpUcs_Lq5MAq8844uqrwvmWcrhwrh
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2539cd cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFhkZguAiDnkHdPgFZwA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfXydSnl1gAuEYW
 efA3QW3o2fsnfn9xrDuKAPqiekF54MqCBucS6Hun3rkKZj8KXGxrZVwsXLI7befY2cxzvMUUW6t
 lqbt/6sNUM5sGm6EPTuhPx5vimby03hCZPN8AnvefIDfaHvHzBLIFN0h4+DfURmYB+NGvfXK+92
 RRmwid4KGWH3xQWI9y7p1cWSWchijbXjA2SwvwIDNEDQiCuteX+WW+elNAmhM+xTotbFU8GZkLw
 voWuiuVRUGSoDBu8WAMt5i28WjWGKu9y2Px2ThIZfa5+IfG7R8r3XizhHFbCsTF1aaPl26IYmyL
 OJQIZmJIks3BU62AGJCLFZ1aMNC8yCGnVCs5Ew4Lg8U1AMmLc9v9qz0S272SwSs172WDckubOF8
 522lknSrJ1XkMNz4K28wDet7hCD9az2XsKS4m0VUSIDWldBpr8kOhhuk5sixQ0gjPsqaTIJ6Mq4
 aQDzYtWmFch0cnwWzAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054

On 12/18/26 2:40 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {

My clanker only found this now - there's a double-space


otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
