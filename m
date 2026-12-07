Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648905;
	b=W7KzAMVxv3i4pY0D4YnbV/r7DEgo0bI6BczvcHjNpVB0nftdcasYrCqHaVoPF98Gx/Dx
	 zV0mmGKMHwO6OkD3e2hcJeKs7/c09wyzlzllh99gKQeUTCcqdTT7Ox8mfVVCoj4i21JCB
	 VeC6h4sjd9Q97kEXJXVJ72D0v9YkxzW+UCiZSE0sBtiTVThrSJjMzRZdLwHuggENHyR5T
	 Sdf/mVhoKrqu1QzOZO7FPApYcV7uugqPkzBd50UZ+Y+iODr/XCQzDzAicQiKTpiQJInQx
	 tNXcakxR42Z/nScHRVME3szrbGJj4GQH9uYT2GLhpMaf1xY/fgkUSwR7yOJEpaluoWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
	b=k+/QY/vxW1oDtDdORpJaK2278rjxfqN5STMIJjUpBt9WJm6x2dhPcikpOK2PzUynWRJu
	 vjqzhs7iVtQf/Wg9qY9jdafIGeKMcvScvkbL0EfCJjgYXDPAOrabNWParYP5f8HoormWf
	 vaM1NCJ5rSAaYvnHQ2ge+7EN2ewz6xQ7z0v7ZmixIb162acrnOmViOkOFWLpLdjWzrf4I
	 nzWzwtPsr7wxwHExtVqGVc1+qLpxT7jvOstwTdazmPiHeDYzwpr1ajc3Im/H58x+YdigI
	 9Llc9u4rV+OVpKvXpda+DUMUFzsTYi39vqEyUJ01CZhzv+DNeSihJAyc8BnbmOp4D2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733CE606A322
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7e1840454
	for <dmaengine@vger.kernel.org>; Mon, 7 Dec 2026 13:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=; b=XwL3A2gI/+4QDB2/
	WlC4k/+wbvm4TwgVjQvkkQtnlN+sNw6RrdNjsTwiQc2ZWdKMZ8C1xIBWRVNHaO+N
	2IFvzy228xx8XJJ+wLTcJFKLvzfXn7uZMk/kBT9VYtHHcPC6Bx764DmSOahEz7d2
	l/49jI6FeJLwfc5owD5sYGttJQPz3CXqEz39hZK4jJtS5FpmU40Ef7YX50lr0WEw
	pUvVh9+y3NWN4qRsv+2/deXJ23hz5wkq7a9/4TCdv2Vud1Zl8D2RMkDGK2ijL0Sb
	s6V+ue6zA8vB7hagLnsl5gcnuVsdKGmvKvqG/QITThrAZPUcgZ7qdOP8two9nyLY
	8rr8tw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hq08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 13:08:24 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f15942731so53328241.2
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 05:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648903; x=1797253703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=ChGAIGDEzlLq0TBxmFrs3cMVd6bcDGwpIX7du5XSJlaym/lf1sIIEvUIMAyGwoNhI3
         tDKHdy+zinOcLy8m9hL0u68k2vxX3ylbUuqXQCU2kTnBBfHzDV9QLKjDmWOiyHWaoWGV
         CiVYGe8etpvNUpH5ZvE88Dczq3rly7zkAu8Yg/IK6f7R5UyP+tsdkzvGuZV+Fz6dp8S5
         sIizHGPQkbOMBfViORZZR1xNQcTJwpwb1CLKwRpHCwcqNSIes3gN+H7VL1bpVuCMcqML
         bFWX6nHkpGccR+iOj74cSYOegTyhb1RgZqN6eHWCM7iSSHuM0910WsuumHKExAaW79JP
         HWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648903; x=1797253703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=Fj8Qtq8OBFsZBoi6gdYv5eli++G81nQn/d8/F9uVqN2Dikx+SdoAYY3QiaI1P79uWq
         EjPptgHzGd5YiLIP/IKrOHmm6CrTIeNAXXxCwQDz2nQOfMY1/aWAadz6va/778KqGBNJ
         K1j5UWGG140YO/UrJud7G/BGqyrHjgLRKe35iWKRcWERJhRPg/JSetzsLbImVPgjjdOD
         n0FxVvrdv9qZSS/rzvn26PNm4S5f5UnW1BKY+f3K1K52EVMmn4iPoi7iRRv1dAiobowr
         dyE2NXOkTjmACcXVc5Hqu6d1xguMNCcaRJwt3YnKY1SrTonnA299NzvsIV6mGe985119
         msxg==
X-Forwarded-Encrypted: i=1; AL+hErHudZRqFiH7WRD4JA5b14nG6kNkmlHPLzRvutl2GQICecVf4n9wumB94pIqw+S8osgu1ejRK6bh18g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wyo4RwLyexy7D+sGP0D1Ok5XBYwhqCsZXTGkmsdBnod+8Zbkx
	3aqjFDT6BJN6+UwfKjWb6773GltjvGmhMmnY3ufIdrgr4NPrXEDUe1t078yaV9FE85/XSk90EEQ
	9XYNzKFt02mJAT75FzhbkUc0zjIoVGgiRDj7nWrl4naRy7rWBRCEaK/zQ3FJOfuA=
X-Gm-Gg: AZFdTZfrcxImupB//N0AkBiIfMXr8CiAVsAzO+/XmJRtesWlJqRskyVvUhuCS0IH7/p
	AkAOZa+ln85sVvwcpCTgQs2ha/a0rsB8jgxZ1E75CT0S2/TEiE7mi+tRjKvSZpQIHLZAw/l7DL/
	qxCKwLxylpPSRa2a6Qy7ZX7lV8XZZiquvjhtSa9ewG7VwT06wMa3QXTH7xxOWP5Sxa0kd3eLFDS
	6W2/Tv83c7u2r3r6tVQkQxWD2CehLFLqzSY81XFg1GC+XiyE5uYFSm1FUzvEFDcIMkPT1uHwsrA
	voBqdD7ikqwhdrOCs0Effwr1MriavzCd1nsPhmuZnK1V+nrFm3R7oQ6fscqENqg3MvGfx/H53oi
	0BP6iV0lq67wog6hKOdgtRK4zgJb76QHCh446zyyWWMOMBjsN7M03WtCgVOOLbQ1kZq0Kag==
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484862e0c.1.1796648903421;
        Mon, 07 Dec 2026 05:08:23 -0800 (PST)
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484840e0c.1.1796648902994;
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5271778b86sm342506766b.58.2026.12.07.05.08.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Message-ID: <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:08:19 +0100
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
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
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
        devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
        Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX6i4M2EEUHPZW
 lTIXub9nRPdf8vWvR65G+S6ksmho8bb7KsBwkvbTLxsne7V+EtSVTspiOjwf9ubUhsKUVW1ivdO
 bwE2Ex3u/peQ4inR9e6Abwf1+ESSsQ6wttmtL9JksmUAjdt28YAKlgnAlSxdpc2GjiaBe7w6xjK
 tvQCbIbWA0xsuJt+cj0q/KVTV9Yk2F618SQIvVxT64V5rWoZhs89uBH9d6OYsEANoA90RKLOGzY
 So32n/6iXcEwBoqmtP6WSgv0PYspOZpp8tBOpbXZcyvpbyts2knrjad8vCEVrpfA9dSC7sik2mk
 VGqHiFJpsjDmtE1YJ+ok8iEutFcRdCb8HWw8RBLnTpFlndV1dVpj0ySMUt5FMTQ8LNJgfAaU4gA
 wdM8JzPs92CtqpTple8YZoAX+hc6SQlShtjJ0QcDP6knP+D8EaQQiXpdrqNbjUkiLzYJ8jBYSnG
 nXoUlKS86YbyKKO9JeQ==
X-Proofpoint-ORIG-GUID: Z05hBfKQ0L_5nGQ_QxwMtRvK0dUk7UqI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXyun0hCOoZQ8S
 hyUozdw7OwGax8I2QOyHOGVuNNHRFXa2TsFa4ZLJagY9xFAdYG8UY701+xe4oxJ8nCe8qg/jmXu
 CtDZmWyan0vL9eABOPvwE4IFdrD4X+o=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16afc8 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=Om024kZWvubvkG7QvgIA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: Z05hBfKQ0L_5nGQ_QxwMtRvK0dUk7UqI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  drivers/net/ipa/Makefile                           |   2 +-
>  drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>  drivers/net/ipa/gsi_reg.c                          |  12 +-
>  drivers/net/ipa/gsi_reg.h                          |   8 +-
>  drivers/net/ipa/ipa.h                              |   6 +-
>  drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>  drivers/net/ipa/ipa_cmd.h                          |  20 +-
>  drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>  .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>  drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>  drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>  drivers/net/ipa/ipa_gsi.c                          |  18 +-
>  drivers/net/ipa/ipa_gsi.h                          |  12 +-
>  drivers/net/ipa/ipa_main.c                         |  16 +-
>  drivers/net/ipa/ipa_mem.c                          |  14 +-
>  drivers/net/ipa/ipa_power.c                        |   4 +-
>  drivers/net/ipa/ipa_table.c                        |  28 +-
>  drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>  drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>  19 files changed, 632 insertions(+), 503 deletions(-)

A 1000+ lines of diff with no commit message doesn't spark
confidence. Please describe follow the obligatory:

https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore

and if possible, split up this commit into smaller, more
digestible chunks

Konrad
