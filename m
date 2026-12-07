Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649566;
	b=D83CMXhvbFqMlWC05RLEzvJLEPZ8x5u5eTkOVAO+UvZfpZ7OfvobxIks0ATdWxI9IYJp
	 ktoQGv3DaIkxgwXRSF27xXgKoGCDE65vfaoQEFVVgUbKZifus1Gs9TJZYfZwz2/wYeB9E
	 h0SvuHfyJ8P80uh5P56N8g/p8ERjWYTV3STFy6oZMwXOwUf/BLnisbp3OT+cJ2W/LtTFr
	 YISJOCh+BxZdEYG2Z25vCwddjKj2i0jIP54tMasnCyqOEfIWy2GXBqYCZD500wKUSIGT1
	 LQaenfpmiwTy7qmO5LmrVPDUvkEjew2BwBEiFYLgXJqbr/s+3/VTOjOsCPAp3yYhWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
	b=JZw4teWlvfVNRqgeBS0ceE+YfbDN+Ozbki2+SQxv7Sn5cVv+HcYFgy0tLCKb6GJFDR0B
	 KQxtR9mIXkSFhGQkDKn1I8WFZHU1mhTpE2BJ4m4YCa+5UjCSXU1QUyjnyCLWBSbNZQyXH
	 f8NNPJmqpt5lao93Ek0YfWG4B1O9xGPHCwitqr4W6pylrD05hHwPwiZ5TwSYoY/QWBmnE
	 vLRLRf7lpBqGDh48375FHHxAdIl4ruFulQxMTu/WHVFz8mt50T2EiMHRJCQZq7aBK8NSD
	 Djl2EQ6hHJWftpWHvhlBjpH4mfrroppDZakOhc/9wVUfIR/nxmz2etcuDtOGvdD6bJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhmnc8Cf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrkTYmTm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B157E606A324
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B157E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhmnc8Cf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrkTYmTm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APpHh069096
	for <dmaengine@vger.kernel.org>; Mon, 7 Dec 2026 13:19:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=; b=nhmnc8Cfz8FP7YRk
	UpTatyOReam1j5xyOg/jLXN/y7Re9luAwsi/nZZAqbzBFbwQscb9ztZM3hkuD5ES
	pfecCHeh+RAZ18P1XzvuoSt9t/uYxOmvWpQV3zmeDJyNFBJ+h50iz8i7BhwasN0c
	31LT7jFehY0kKBcaiYwpxlRCRuerHEwHsk2TKBH5hlMKoG0z105magnwLNn0uVbq
	CWFWRlAhIXYKaZGP64xS0AOVuQDOofpO9yGgVYUBw+xbYeY0zmsDQroh0xnTOcpn
	hu/G+8u/b+zlHcU2sqnTcovZGrltvoVPeIH2WXUDvvti/QuYU9o2zHQVEeoZrfW4
	Wp12fQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gy7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 13:19:24 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e12db7450so46800241.2
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 05:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649564; x=1797254364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
        b=JrkTYmTm2+kGrq+9PsnTF3JV/VzdgciYIlxZEGPN1PWb4fevZX7Pt4Yto9ZUjyxV8D
         ZfbHtqacjOyXm9vnQ9gsJ9ipKGpq/jLAQPgAEg7GstwU//V0Bmtt55pjEYiH4JJlIsk4
         Wr5fpjzVUoptNevX7VTd4HZBVBQHmu6VBsaqRlzbLPyJFoHQq1zYE3ky4z3WM7oeI9LX
         F0/jtM+H5JsDB6ug9NnorkYphzvuMrDcXwfwTyM0Sve/jwdGotkKdb3/siankAopqy1b
         GYDhJqq9JuDsRvR0ck1/KgtZzx7gWiM1VcCuRAP2Kl2GppmO/qKNlHIYCZd+RxuFxaH3
         +u7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649564; x=1797254364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
        b=jAOonZ8fiQb7CVvOMlNnog0zl7ArGQexfO91vcn3qpspeZwbpnj0WIMNvxJP/BWc8D
         soj/rLaROwNjCE06z55RVlQFh49Yh8SW3iUJV4nWNJxui0mxLNRTF1bex5bCHd7Obog2
         W8gOMZIh3iX7Wq4+EMZbEwATpw9nq9waX1C74pDOV/isdL/ETTzu54DFl9prrqfW8Jfo
         AM2Edc9T8GzkfZNw9wIIvd1I6bNxepSkewHpPGuP7K7OcnOl6abShCCrStRc42owBV7+
         XpBrqsWYpZSb/Jgu5rFkjqTDstW4VG9YASWq3w7DmTpmybrkab0psmSj39MROkwiCBRc
         o49A==
X-Forwarded-Encrypted: i=1; AL+hErHUbDO+9zXtj1aUW3XSX09uG7Y8Y7O/5ECRNRSZ3AcaddhYAzBWbq6Q22p3KPNWJletUY3fvs2rpdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvITN3viuxgsp9B/UX47EZGP0tOTe7geygFtD1X0hpltVT7UaM
	FxQS1bB5mFBVy2sZi9AqXbYtB6iy0ROfaR9WupF8IXaaec/zTxI+d/O/Ehvq4U1EJ1vJ5XuKoIy
	4mk3bmGvts2Dz9j93jWLnww/oC/X3E5f7+xmmH/+T0J7jYPWduJ1T9HLrcc9kP1g=
X-Gm-Gg: AZFdTZd2dUmIbWvpAfkiU8+CzRbeEkHPdEajvWVlpO5DvOAlyj4F30BoCyNVicb3yXj
	yLoTHN2mkH+dMY0o6mOIMGLXCDtOWmTu/DjvHYcqmZ2nJHioG9cNCS9Grh1piXdWJQBxTEnuZE9
	EMhjAVF/U5GhS46mlMr7N3Dzz840GVBI6eZVtSQD07VgxKC/wwkNud1R5NGCF/bJ/Eana49fBSP
	kkygRCENzAV+FqeLym1nZuMsF48SkdkuwxkTwtWz4atk/hl+zWhR6HBo123XTR/EhT/rtzLJwBC
	zW1H/z0SoT78A5yFoGdnJAPhv/oaqS6VnNQ+tpzofcA1j4FLzGDE9cW4BiWwfMpPLqxzg5DIw+X
	KfpDZVXTGX8DJ3KS+ohaDmFD5y9Ihfpf38qsexN6b5Ghehy+nDuvfwtUHAyuCnLMJWxeNkQ==
X-Received: by 2002:a05:6122:6d05:b0:5f0:3d21:edbc with SMTP id 71dfb90a1353d-5f03d21f3d4mr1557698e0c.3.1796649563764;
        Mon, 07 Dec 2026 05:19:23 -0800 (PST)
X-Received: by 2002:a05:6122:6d05:b0:5f0:3d21:edbc with SMTP id 71dfb90a1353d-5f03d21f3d4mr1557674e0c.3.1796649563148;
        Mon, 07 Dec 2026 05:19:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b91a1sm429551666b.8.2026.12.07.05.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:19:22 -0800 (PST)
Message-ID: <b6148897-af01-4e76-ba4e-375a6f3d3d42@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:19:18 +0100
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
 <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
 <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX/PakPgKyo3qa
 9HDVXUjjuqnDdmMGnXXTnbk+WwUu4CKMZzT4TX+OFLE6inYeJQ1lR1ndVYkSY3kjn8/n9vI9OjV
 jhrX3Oy1eTmQr3/8b4WG3u6acO+ZeF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX40hJQNAHfvtV
 IIU1ktpk9tBBFVgbZHjiAzn9cvabZu3y4jky6ST4a2b2BEoEfuzK4sm8LOPVtisd8uBFMWtyZmu
 iRBpoVi5LEhJy5fOtqQk1PlPWG/3LZq/GICbUBnOPiUZPLV6V2vaLabNPIlxXvwDtMY7Vgi/zVm
 bwtceRIzAc8YZgANxtn2tmFLYPVapx74VGCwr4X/Q9CuSYVp+jrWCos7vONBvCyCFysinvWjOQ2
 JfYi2V9xZg7LBd1RQ7709ooFdo1aiZ3fKEf+gc31E1XiWXDW0fxUv4HmaHNO75x12ZI2i4SpEUa
 Vb7Fa/dGoq1wrZ5yFJWJNwG8VnG4VMYepX8v9ZmCahO0JH7WjM9GTczgV82ckq0loInMdDssFIx
 iZg3nLqpFMw1Q+JsY6S4NyXi/lkdz79vdMAixIdlFDxc+jUHocn6mo0KemYnza5Xofdr2UueDWy
 wND434AUxUZHN9DtXQw==
X-Proofpoint-GUID: USN9rLTyuM_TRd8uTDFEaQmsB_ct9XXd
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16b25c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=GXe3awW-x_Uqrz-KQJUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: USN9rLTyuM_TRd8uTDFEaQmsB_ct9XXd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 2:09 PM, Nickolay Goppen wrote:
> 
> 07.12.2026 16:08, Konrad Dybcio пишет:
>> On 12/7/26 1:46 PM, Nickolay Goppen wrote:
>>> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
>>> ---
>>>   drivers/net/ipa/Makefile                           |   2 +-
>>>   drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>>>   drivers/net/ipa/gsi_reg.c                          |  12 +-
>>>   drivers/net/ipa/gsi_reg.h                          |   8 +-
>>>   drivers/net/ipa/ipa.h                              |   6 +-
>>>   drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>>>   drivers/net/ipa/ipa_cmd.h                          |  20 +-
>>>   drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>>>   .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>>>   drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>>>   drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>>>   drivers/net/ipa/ipa_gsi.c                          |  18 +-
>>>   drivers/net/ipa/ipa_gsi.h                          |  12 +-
>>>   drivers/net/ipa/ipa_main.c                         |  16 +-
>>>   drivers/net/ipa/ipa_mem.c                          |  14 +-
>>>   drivers/net/ipa/ipa_power.c                        |   4 +-
>>>   drivers/net/ipa/ipa_table.c                        |  28 +-
>>>   drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>>>   drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>>>   19 files changed, 632 insertions(+), 503 deletions(-)
>> A 1000+ lines of diff with no commit message doesn't spark
>> confidence. Please describe follow the obligatory:
>>
>> https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore
>>
>> and if possible, split up this commit into smaller, more
>> digestible chunks
> Oh, my bad, forgor to add a description

Please also run b4 prep --check for the next submission which
will run checkpatch on the whole patchset, it will point out
some obvious problems like this one.

If you're into that, you can prompt an LLM with something simple
like:

"""
We're in a linux kernel tree, don't build it, don't edit .config.
Review the patches on this branch.
"""

It's not as good as sashiko, but it gets you ~80% there for a
couple cents (with the cheap models at API rates) or next to
nothing if you have subscriptions/a local setup

Konrad
