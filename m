Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632339;
	b=YBiCqll/pIBSN6lrkmbV3tUZgo/SRb1HhUI0P3vqgHEuktmRNB4yXZBqqbQi7rFDQs89
	 lNm2nECZ7fYJMXJTKrcwzW2vfBOptTTLCD/Cq4ik3MejYtFYuUk0jEOCFXROBUyztM1La
	 8J49/B6nNuNVUOGY91wnEfaFpub8wZ1eOmsWtLxAzeUu6ngJMyBOwj4Q2fa4Yx4aWc9Lt
	 i7yl8/3C7wjaxUY5wHNDDVuVux8XiMfNf+0nLuOLadUyn2GzNCkzuK+AJiakC8G1QZ0QR
	 l3AuarBoHiRqhjunbHXxFdLtB3juTWrtOyA/VlsU1wgeZhT9SmTFnyDX49Z8Qy2MUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
	b=isrCTV8AC9HI7heEZ3cZ4W8HW+nW2CTH1oi73hwW1u0yFHmzFzn9B+8VukVmA0r/oZi0
	 T+R59El63IZt3I0jh2i+FKcUB+UZJAl3lPOqnBeWA7tFDl6aPIO+Kq5yGks8oZOA1RJfK
	 uvBB6jH9dJjeGwLtQF1FY+fkIrvX3i0YTYMKLLTfWZ6F9bn0FkjODzBF8PEuJj1OeVmSK
	 yJbGqQwcycnlldWrs3SaTgeu1Ja/9z4UwWYaZAOxUvKafHJYnCIrtQANTF0IqTWewPRBb
	 5XWxDV0xMDxo2TWxxZrm9utC783LyK3EOhyh4v7hu04Ycg16LSIgFupku5JUY1coGYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gW8Gb3Bc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJfDQ4Gh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F290606A31F
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F290606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gW8Gb3Bc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJfDQ4Gh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k60K2322150
	for <dmaengine@vger.kernel.org>; Mon, 7 Dec 2026 08:32:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=; b=gW8Gb3Bc9G8N1qmS
	b919OJwpOc9rguDtkt7QhvrQ/I6X0QqW9xT3A9x1Pzxodpsf5QWiVNabUHkLUL7w
	DvaDF5+oeIX0CjracRmzpBb+2JB4g/L5cYWbY9M5EuxdWmhSMCNCDK4GJjTQ0FB2
	X4QawT0koRtkM/+uPsh25HQ+SB8ofwYXf4CBMC59JrcxgOn7c/a60zM3Y/Hkgxuq
	RRZmwoAejuC2ubGRE2JPpsHXRiuAPxy2KblkBqoeMs4J8EG8SzuaKKwgiXPI/qLm
	P/3C4QiTV/2nJOss9oH/Ukmd6605SkCy2lt2iZ6truHi4k+PdBa1sGebLYt5+gS1
	Mb3uew==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6h5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 08:32:17 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so40949445ad.0
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632337; x=1797237137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
        b=dJfDQ4GhE2ROQM8+bbq50IfbiXORnQmsRKiFBH8RYP76JnoX9R76ocSXt638iHPMYo
         zlgHdaQ3/K6ZRW+wmw4D/7VkRvO59GNSmXXtY5qwO2hibUqtBXjFGL6q1a4bpIlMMhWu
         M4QPEhNd4RwmtAOooLzC2FFQPJ9QuqmBtLXzGF53S2Mf/mfwL1Q0WYJwJKSWEJAxSySE
         +CkZqoqFss+7gDiT5WfLVjaWUP+jFfY8WjNwjiIEE6ETkfrI/FziAUDmTSrTC/JPQ4Sp
         gWF+HjVdJE6/kXvDw1OyjK48ZyGcBvWqnYfdaWSqNBfiMI8ndpzIQEDJHh6vfgQObVQO
         byLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632337; x=1797237137;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
        b=ck9vk+uz/B1XZFcIrCfxM0j5l5lzYkNwFeOxmkkOx10XxVsybAEeAxd2Cld1XAcphG
         mmd6UacXHk3DjI182Q4INXGPX1eGxdkFXnwW7UpkniyRFSq9ZPY5rC37tHDA+9DORifT
         lyyw6rz4Ncmj94l0Wzy1uEaUoMbUa0f1oOO5XI5MwFAsnzARmd1Co2pvRWBwHyGYCv0M
         IxMuCIuHI2Z3ZhghuPK+Ws50LEk2P8NeebBv2PQ4AJwT2BAJzGPZtvWRw6D2raClxC58
         FPFiVXH2qXlKtNI8Hnq00ldofrgFKUMO/O6urv5ql+KmLo5eNPPgd8SqhEKDYvEY6vAu
         FoHw==
X-Forwarded-Encrypted: i=1; AL+hErFAE+/UO5rMFu99jBGOvTjmijIGMDRZCcSpvx5FZFW9kVKXl66dTRYdEjs5i634vmvGLkqtmMBwC0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoVBC8b0iljZ5s4Sw3oo+Q4DdF7VwGL3nqttRXRz9K3rBs6D8+
	HlmJmWRylazOQ2vKMqUakJfCx4aAN4J3tBqeRMFroIAlDvWh+dZlGg3d6NFlmwBenC3ZNvqiIXn
	KQj/A72SX/lNVqlFglX17GWoyBIEqKAIHJ9cU6FhS9eaW/TLGKaPPsFxXnyXcTa+5A5Oh42E=
X-Gm-Gg: AZFdTZdpBSUKS28qpwbPf4fRyuwbj5sS9M/xfNqa21tfkckwA8K9AB1gA/Vm0gD6Y3N
	QaLSqYXLVz5igwZNr+cShqA77N8Qrc5CjIpwlO7txUvXWvj1VZJXNSLzQDomPYmT7WZIwK19wui
	NKZn7sltsuzaG/Yk2WkqTldLFOrisgTZbZqAYWjkFSvI/Bwg/Z/GutGy+r8u6i6Gz3bTQEKgMnW
	sWxVULJuEjVUsw0kdF2Vf9TD3hTvYNyRVC3djVpP7v/CWSgSttnLR5ZucZm1l5+mjbGAtlJSuM+
	xuyfQPIHqxgc2QXGi5N1I3Dc7e7bO1F9g8cIfH/sbt7Imw4+cZ6RQztwaOgDWabFVlGf612YmWy
	WQRZowsqURrWY4tYqWe3LpKJxj3nZVc/CVr/kSPr8ANOJFApIEbW24DaLluigaPkoUDm05e/Z77
	Q/os5u
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr9257330a91.10.1796632336880;
        Mon, 07 Dec 2026 00:32:16 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr9257315a91.10.1796632336392;
        Mon, 07 Dec 2026 00:32:16 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7082008a91.3.2026.12.07.00.32.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:32:15 -0800 (PST)
Message-ID: <8ad0a412-125b-4079-a46e-b5fafd107cfe@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:02:09 +0530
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
To: Frank Li <Frank.li@oss.nxp.com>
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
 <axGWdAF-wBmvywQW@SMW015318>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axGWdAF-wBmvywQW@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX416gpyeE1pXj
 jcRCDx2CjkS+B9DOz4BPm+a1/LnpF0y4AuBeNV9i2+mNbTxSsTuwgEKMm94QIR87MDFWI2seSGP
 pgK8ll1BwucIQCW62JHD7AQlJWJni2Yca1mJqx/qqtqcFrNerYBGMMApPUtagtXGe0bmU9xfYFL
 rPPXMXRor49e4PpYWHzL3Y5OGWS7TM9TMSoV25BkXojfGLsUkadvrGotG8R2novffMpqfh16beC
 2coc6fFgueZztcu8rQ/kjo5bX7RB9s/+VtOMYPN6kNw7QRAWDKunQDkhILvtoVwbUUWOlAazUeN
 4Pf4AvHAJpeCUuf+FB0W3scTYT6/KJb+32Y43Gvg8ZulP9fVJy/5Hq52qmvlnNujsdho/JmvdK5
 r8vNSaBJZftdtaZWudDH7OcoAbXyRU5GGFqD1HlYEclXi8B+V3oE/5gLyPbYi+twf7Zt3b1BfnU
 Zyi3lLW3Tk16mJYHUOQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b166f11 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Ufkd7TeN4SElXZdTO5sA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfXx9PIw3YPQr+4
 KhMcxRXs52qIovHAly9KhgNqgaXsF9b26uMVc3CmOiOqKAra71cfS/0v+FOiCBo14d2Q9lTo+9d
 sveqjv1FBzSe2xS21Fxq7YWkKS7/OqY=
X-Proofpoint-ORIG-GUID: jJQ_s7c3SaMzmtKxkQGL1cPrbweBOWbZ
X-Proofpoint-GUID: jJQ_s7c3SaMzmtKxkQGL1cPrbweBOWbZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070023


On 03-12-2026 09:49 pm, Frank Li wrote:
> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>> For device-to-memory transfers, the BAM writes the number of bytes it
>> transferred back into the size field of each completed descriptor in the
>> FIFO. The driver ignores this and always reports a residue of zero, so
>> clients cannot tell how much data was received.
>>
>> BAM-DMUX needs this, because the modem can send packets whose length is
>> only given by the size of the transfer.
>>
>> Read the written-back sizes when a transfer completes, and report the
>> unused part of the buffers as residue through callback_result. If the
>> BAM reports more bytes than were queued, mark the transfer as
>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>> short, the received data is not contiguous and cannot be described by a
>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>
>> All existing users set the plain callback, which does not receive the
>> result, so they are not affected.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/dma/qcom/bam_dma.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 53 insertions(+)
>>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..b5d661b9af3df05ebd1ef909dea66a98ba938915 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
>>   	return 0;
>>   }
>>
>> +/**
>> + * bam_update_rx_result - account for bytes received by completed descriptors
>> + * @bchan: bam channel
>> + * @async_desc: descriptor whose hardware descriptors have completed
>> + *
>> + * On a producer pipe the BAM writes the number of bytes it transferred back
>> + * into the size field of each completed descriptor in the FIFO. Report the
>> + * unused part of the buffers as residue, so that clients using
>> + * callback_result know how much data was received. Only the last descriptor
>> + * of a transfer may be short, otherwise the transfer is marked as aborted.
>> + * Clients that rely on the residue should therefore use a single buffer of
>> + * at most BAM_FIFO_SIZE bytes per transfer. The residue is undefined if the
>> + * result is not DMA_TRANS_NOERROR.
>> + */
>> +static void bam_update_rx_result(struct bam_chan *bchan,
>> +				 struct bam_async_desc *async_desc)
>> +{
>> +	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
>> +					    sizeof(struct bam_desc_hw));
>> +	u32 i;
>> +
>> +	if (async_desc->dir != DMA_DEV_TO_MEM)
>> +		return;
>> +
>> +	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
>> +	dma_rmb();
>> +
>> +	for (i = 0; i < async_desc->xfer_len; i++) {
>> +		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
>> +		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
>> +						 MAX_DESCRIPTORS].size);
>> +
>> +		if (received > expected) {
>> +			async_desc->vd.tx_result.result = DMA_TRANS_WRITE_FAILED;
>> +			async_desc->vd.tx_result.residue += expected;
>> +			continue;
>> +		}
>> +
>> +		/*
>> +		 * The next descriptor writes from its own address, so a short
>> +		 * write before the last one leaves a hole in the buffer that
>> +		 * cannot be described by the residue.
>> +		 */
>> +		if (received < expected && i != async_desc->num_desc - 1 &&
>> +		    async_desc->vd.tx_result.result == DMA_TRANS_NOERROR)
>> +			async_desc->vd.tx_result.result = DMA_TRANS_ABORTED;
> Suppose need break loop here. Need check following desc.
>
> Frank

Agreed. Since the residue is undefined when the transfer fails or is aborted,
I will break out of the loop in both error cases in v2.

Vishnu

>
>> +
>> +		async_desc->vd.tx_result.residue += expected - received;
>> +	}
>> +}
>> +
>>   /**
>>    * process_channel_irqs - processes the channel interrupts
>>    * @bdev: bam controller
>> @@ -881,6 +932,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
>>   			if (avail < async_desc->xfer_len)
>>   				break;
>>
>> +			bam_update_rx_result(bchan, async_desc);
>> +
>>   			/* manage FIFO */
>>   			bchan->head += async_desc->xfer_len;
>>   			bchan->head %= MAX_DESCRIPTORS;
>>
>> --
>> 2.34.1
>>
