Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632583;
	b=2VX1HogDKPpPagJxzU06G6hsIYXNabhNXsVd4nWbI8iLbcaf0WnvFqxUpGNn2+/uQj61
	 qmXh1YEgPgWpgsk2XPJ6keP0/VoweRFaevb0k3nRVg1FounK0KdR3I+2Eu51cWYEq8884
	 8uXMGSXILTWaSh26EDWPvYknrm/11YfSAXZ9+ImvHGflUCDw85JRJUhS9O9r1HKDhKnc2
	 V7mqIDwsULy8gxayOCu3YpgWTjHZV1EfMUD+Lr+9WinVVPwDa+Qx5vqQ6RZU5Wduyko0a
	 ij3JZSs5PcfDuqWdZUnTcjdv8hgWflmVvsR13pk2S+uMMzvsA0LgDerDsVV5HHNJgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
	b=ajEyfdOmfCBCV46H+3c8xFoSChSNyNlFBk4In51qJ6OVSEJcxuRtiAbC498eiBbwArxR
	 yBvprPLL9BakLFQo4eL92/qGpnsLKhZF/Kt1mK6ZKSDEGV0mbCwNt9iWovoRbn2gfeba9
	 CqLPvuxGzUdfmj1VqosJre6+FcRapW1hkdMCgJps1tEY4Nx5S/vaClvSD/bUS9p2DEwLW
	 ctNmmKaxATORASynmLKXuG/eWGZFWx+E1bZ09l7lOIKeZ1qG1gkkLKvyKpRnKR5vFdlKk
	 970dXVa4uKcfiq/AmprSGfoRDT7t1itZoqFavDOs4m0zVDD4bFveFXT1dlnDq9bmQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErHIuM9e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAh5dGZt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4337C606A332
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4337C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErHIuM9e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAh5dGZt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juIG1026176
	for <dmaengine@vger.kernel.org>; Mon, 7 Dec 2026 08:36:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=; b=ErHIuM9eNhPSVTlV
	vy2SSjaWajEyDXcSKMPF40/aaRrzg/H8BRvIZg7ISUL1p2QDKlvPUmC9OpQZZNXL
	NWqhLBxPUvkxedqJksNwNinDEiQ7wUKHf9i5kENPGluD/RyudlzwsccB09Qc7+5J
	nm3TmerMOd3hSstVibutAW8V+wY7ElQCIcUUnF4/i6O1MmMbGCKdF8WBAM5/MepT
	KbJbrCucmsvW+jQhIckOD2qvdYsKCVO5PZkPxgeRUIkb0XlQZogRC1pYnJjtTdHv
	zCc2N5uL5yvAivczvuOSVTgK4q9/vZAAMzBqp4uHyZJMCUA99MQveFOqqXidz8wS
	7Pf7Pw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpeym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 08:36:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4622425a91.2
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 00:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632581; x=1797237381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
        b=QAh5dGZthj7WMedNwmMIdnQ8maSAfljfLgSYDXl26tv6M6PZrBd4DXtYX5ulD9/e82
         CkODx6K4NrZhb1cWsNGD687KO3MuB9YicxXJWhDuRh3hTjxWBsLDAIlSD715UHDo5GPS
         jH3HUs/TIAYiYG5R0XsU2IBcbKs+5xpHbfB+waJAg3ICJD98Xnm8+LKPUGJ+DwcZnKBH
         sjKXWo89xBW5TcFbYTd3m5tZAWFuInJC3oJTngakwTn0hJ9+10mOxEp01XXqjRVh/Sk2
         4TNxpMnlxj+YdZsMQHaC4eLgPYXJFsvI1k65S/BJKApS3zBA3JoPxyp7lMIzvmvL1LCM
         Ab9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632581; x=1797237381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
        b=GNVMwgDdsj03BSst4wTi9C4xr/CPXfYzCWXnMUei4TfmIAuGZmoWGapzyhMDagyl74
         Xu7yhq1xdqY0Cjh+GbT725EfkFxU6C14laXp4yQdxf9fsJTCxwEYrALi+QUxwO71ww78
         L2U74x3UwBJDCt2lqgCfMM32zbmV1DeE919dCn0SJvHiqblOJzKRxmqytvMsu2obSQRH
         iQTo2jDUsMgHUEdLHj9dWGHnPXrKd66marvNfNyqtDDphbz6FBGhOZCx5eclidVl9j48
         Dd8iZRVrtdB0LNP78A/vs2bMQeH4Ge6bsbB2bRULkSN6eRXJIR204zx+9lHCMnT4/eAI
         amAA==
X-Forwarded-Encrypted: i=1; AL+hErGJLq7SGeb4bLaKH4Tx5yq+jzDob5apJk1KZI56uKUVYOK7xCNuVQ86ZKZmjiZqo0gSCufo6PYWkps=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHsjf7dg+ufegnCQC+isBJXMuQl9TOwvufx1tnHBHPS7Wl1bdK
	6JsdRNgdjZ15H/aD/Je0zJa3L1nUgMa9+D9ew8EVMSpkwpFDm7f0h7fxVE1rHanPUzqsOmXLdhc
	vgp6CrhKhY+nlNgj36GbbOzZsRqfzPL0KA4HXxz47UDEJd/DEonWP73QN1JGV87c=
X-Gm-Gg: AZFdTZevyJP3leSqW5QoCAFCvKWbHPOe50AXmsfla1fZt+MqxUueJsBHvL1aU8dpNky
	jhXyVg6KAYxBJ22t83UWHtL6bySJy7WqJ+Tk26/OelQRBXO6xVSCz8E2IXCQ4Eq/0AeU92sPa+z
	/aytHVB/KiF7eQSDmOJXwhOtLXD1Ycva1UztnY2G/7zw3MuzccaWzN8nkk8jr+ARWOyVhMegNe9
	Nh807D+w11EdlklxEBXbwFyOztOEjsdxASIfhpzcDsd3UkzEjE/1GfZ7TjmHIc5c2EYUfVTlFeA
	9hxwfetDinatnjepakIRPNDjM8O4sUnkQHw2+GXklyemt8GSK+Q6P38R2EN7xJE5JrT7s/UHDQ/
	NStdZBzhkaEz/pOdh++SDxhuLwJN5dpbxVAXzKnUpYoQMoD5l1hodyJ6SrtQHmBb60nyp9teQ1y
	hsoogo
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr9278378a91.60.1796632580642;
        Mon, 07 Dec 2026 00:36:20 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr9278352a91.60.1796632580081;
        Mon, 07 Dec 2026 00:36:20 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm45382305ad.7.2026.12.07.00.36.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:36:19 -0800 (PST)
Message-ID: <b9dbac95-9d72-4ed6-9fa7-351ecefa998a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:06:13 +0530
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
Subject: Re: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
To: Nickolay Goppen <setotau@mainlining.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <axKRmSq4vQwAlrgM@linaro.org>
 <a5cf7ec4-95b9-474d-9000-dbf533f2ec31@mainlining.org>
 <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX6UayqhdAbNMI
 fepK6yXwdyhLguRJiUCUjF9vHQNw4t7tUONTTbeTjrVfgjptmfiH5AGzVPbhcU02F6t+q/FPuCw
 NF/EE4Gp45jC3mFtrcDHWhc7TOPmJqo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX8Uxujk+4lSYp
 0AzD1yA8nhLQlQJ/nS/VtyH+wIinW6679wD2PrFpDA48To+/fv1cYNSLC0Gb1fOkxtEiP+wMnlk
 46NOXTls7n8veXYC4zOWyPoUHCjMbn8IXH71mPHw6muSqKIOXbT3rcvdOpxLeOEgTfIewuvOLXS
 XarvbKvwWu7P2xhjksCp7X5p6Ihase4peAx4kgmoJ9J8kmUSkEucPyVZjkzP9GYLGkf6DhV6rO0
 dMKQMH3Xk3/9CSMKg8geg/Q5DHzyl958TY4IOHtdW5hG424k7x8TmheuPFw78lfn1PQzkouvLTz
 fk/8HDskSjtHAbSbz6ZxyvnwEpOaegJEiDiEQ1zhEEARfq+oj/br1NDF19Uq371GfGCkIu/q5Ss
 bG7stm5z7Qnm06xpIEQm7h51QtXk8elw1ZHOqvm4DSEHtIk0tGpcVGw9Wu/kHjfJIlfLVs4tGi4
 Yy96e/JjlYmJH0TplDg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167005 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=4ueA97hp-WJQcxOwlEEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: GtUUyRL_tEKncFVxZ6coMrzRzUZ-u1A7
X-Proofpoint-GUID: GtUUyRL_tEKncFVxZ6coMrzRzUZ-u1A7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024


On 06-12-2026 07:00 pm, Nickolay Goppen wrote:
>
> 04.12.2026 14:31, Nickolay Goppen пишет:
>>
>> 04.12.2026 13:10, Stephan Gerhold пишет:
>>> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>>>> For device-to-memory transfers, the BAM writes the number of bytes it
>>>> transferred back into the size field of each completed descriptor 
>>>> in the
>>>> FIFO. The driver ignores this and always reports a residue of zero, so
>>>> clients cannot tell how much data was received.
>>>>
>>>> BAM-DMUX needs this, because the modem can send packets whose 
>>>> length is
>>>> only given by the size of the transfer.
>>>>
>>>> Read the written-back sizes when a transfer completes, and report the
>>>> unused part of the buffers as residue through callback_result. If the
>>>> BAM reports more bytes than were queued, mark the transfer as
>>>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>>>> short, the received data is not contiguous and cannot be described 
>>>> by a
>>>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>>>
>>>> All existing users set the plain callback, which does not receive the
>>>> result, so they are not affected.
>>>>
>>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>>> I think you should coordinate this patch with Nickolay, there is a
>>> similar patch already on the list. (I haven't checked if any of the
>>> patches is preferable, I suggest you both cross-review/test and pick
>>> your favorite for Vinod to apply). :-)
>> I need to test a patch from here
> Replaced my metadata patch with this residue patch and ipa2 still 
> working, so I'll use this patch
>>> https://lore.kernel.org/r/20261116-qcom-bam-dma-metadata-v2-1-aade3a42fcb4@mainlining.org/ 
>>>
>>>
>>> Thanks,
>>> Stephan
>>
Thanks for testing the residue patch with ipa2, Nickolay.

Vishnu

