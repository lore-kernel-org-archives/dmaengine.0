Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=GZh+YBU5WNLGhVwCCCG+ZdufWg8O5/Lq9158tVm8idUQwK8bw3yllIhuHllT6fktduSq
	 MiEQONZteVRQ0Xsk2rxD76xD/kTY+LTsknMrCDSaMK9miU9eCc0giYdc4Ksn/VdWoJZ9b
	 meWGtX28nt8WVJruM2TZwIO13T+KIRQPAFO81NumGYXXEJ0+jVgbte476O0TqDVLWYxbs
	 +XbF/MCn/KK/FIZLVoXS9U/2/fEJFHzNKTFNQ2jEhURRw598uGn1eklnDIeIc/pNwkw11
	 DYYovUbCNtTsDeSqZhTtCs5owW4sxcZqnynsClrH0/SxOOLR3IUD5BNaBXhzSAn/fjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=wUC5oiMyh+wessjdkM68PhwBSWABMztB2Cdg7Iqc1n4+LPCsLwKhTZy6VeMRCfpi6l0F
	 PK7lVeT1yVSN2gZPBOurwMGSdpslh2xUnxYhoFUQw9Q33B5YhHdxwIUfefRDwQj1MuAA6
	 y3nXxaJw8g+erXz2Y7gZ41JT1fT1C5E5XqPyekgSlRXV+tTAF6YFyQR+/RNBX6nwz1H97
	 Ih5T87DHLED7ySJ1kmWFd4gyydOerjuN+dq6ATpBE72Y1XRxXl5EwxKMr5WeqcbyX9mdU
	 9yzmwhREVQcejI9c3m1W1eR+6MiNYlvB5MTfHgoJu7GAIcU1vD0KlK3s/mFH8O6nZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFB7606A32F
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFB7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfk9L3727360
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9mmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so101636e0c.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=yI2V9RU4VebwSnb51QqvGoY6nIBA6MSp3xWryYiQkVLctoCcAdPDZjlEIyGpukx9QB
         LiB9giPudMSuwQMCX4GPcN0P0wr85SCmvS512UKNnKbeo4BSM+l22gUEDM3827BeM9ti
         a2r0UszeGAZmiGEgFTTKoSNnumyLHezzZpmvpXuwgdPR8PLNm6NcIFg+dJ2jr1Oy9jMT
         yIOO5mf3W725Ru1VUz3gtN8Hg/Mmkwtwic4FZoBqkUMtHWr22vT7G6k8jVEndlD1mGQ1
         jeNlG16p0dNZr/8VYq8+Uh13lT/BQMmLdxV2UyRdFlQjPY3dGS3IVnxAgR2KOdYJiRD4
         tuiw==
X-Forwarded-Encrypted: i=1; AL+hErGKuVTqE+QFJrVHz1YDueB0jvlAvTH8NYEByWC68JXtVpCCaf0m/ICWPriF8ATY/AtXM8i5wxxzq80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtIFwKGWKvf34qGz/lJ5CBxUqdGjlKxNPXEcDDxknYGmYbapVV
	qbPkJ43EUFEaDIVbvZrasO27mAXIXxyHEh1B37IwglzF3RIVwceoa3uv+DUyX0hUeYcfEGlJGf/
	5MFGWdvJmu92zG/tQbnBdhV+J5taiiHnqyE1LBqgXEj+LbA1lFA8ECnWf5b2CWO4=
X-Gm-Gg: AZFdTZd1wcFIEF0d15n3XoCu42jq7rqX3L4RckcPLymGz19ObPMgaws35DYJxdxCWEw
	e7e6RCerLnMxpqB9m5s0oL5cQOxmOT31udaSuqeN2w03IZAH63BRmhYYvphlvvY4ztZHBFIwYTp
	VvAIjqp+VH96hYU5Mzah9TE2UANyGDcQp+bPsnoaTX/VsGwvRSP8buc4/e0O/UMAxi6uW9lGypj
	SnWw4+n2of6UL2iqKRxafhKq7cg6LOxNcurFMBYQubydIhN4Md4fJD3FX1XdLgqJ/7Rao8V8xrk
	RYM8HS0G+vCGgJiRknXY3x6ubAkgAXwnLHeMO1dHwMfT6hNRDwC5ySs322ZZoCeyUvgy7HQRy2n
	FydhG0EZ4qO2gEvqSZIGOsg5ctDxvit+5nma9uSAq5unCRZg+DOA8EG/QTQFjK+Fhwrefsjh248
	nkGLdpSQ==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786890e0c.5.1797600060220;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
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
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX6T8/FWN3Y8ww
 HH0rFUFiPe9TlVZam4uUYvUsP0xe03cQu7BspMfd78cClOor19s5G1ZB9UoWKGsddT709NKojcx
 6up0jjggBz771PIK3rDHMHw17tvhn8N0/pECl9mG/UVPl7dU7KeWCH/8fUu5fMbqYjUFPYlUOuQ
 OQNy8hsr0SQztA/ghI6pdQPCfzCgJBYvlIsamsBhOJbumOKONITgQzPvoFXnEKDlhm9EJuH/8Qd
 6uLQd4saZHlv6NATTX9COMkVPrLWzLw1eh6y09RV0Dwhkl1uApSUIUfZAIME8OF5rPDB5o0aEXc
 W+psKmLwdj7D+GmwUi3QCMKYHkcFXRiL2xxy2JJl4C6gVJCPlr5JGkjXNAImxrcnmBwLahWrH3r
 O5zwf+3oww6V//w1UBa/MpsJjfENT07VDmrxTgwIFUuB/hh8cXWa3pDvHb3WbRyFzwJGv7zODSI
 LtynxrcxU92UuYsxpLQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25333d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: qWyovCAFyQjMyf1sD4AtLB9RGZ4qGxGG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX3rCpKC3p9yaI
 97AeAEjuCGw0DGxaAhx6SYo7/SIRIK+KK0GsCBKQExHM0RI0Q4jLJkD+AKeFgJPAxBXzpf1iZFr
 pfI9djmZ74+f5DZ/Zy6kPuOYPnq0+rw=
X-Proofpoint-GUID: qWyovCAFyQjMyf1sD4AtLB9RGZ4qGxGG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
