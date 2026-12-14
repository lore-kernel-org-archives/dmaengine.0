Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242761;
	b=1FQgneRRwsFn2NtX2575n9MO4p2PAng4mGNtTAH8p1unFUeZfE61eCbjoucmbd/9qibp
	 vIlEDpkPlW9JCM/Shpd0/6YzoYdXX2CVQAb1PZ3zVtUH3JRdtAq7ULSYjhA1LEhB7YNyK
	 AXyXGXF9F8BjUbefoLbVUg/C0cKhOLKEp73l/n0H+ToQOKUg40E5eeIsBRNlSogPoYQxb
	 9SiB/OfV4B0cH7OvS1sn7xLCHdHaMQO01rgJp1QKcWRIp98A0wvbaaw9cwf2NEFq27yx7
	 nTdxkYLK13zJE7LWFVZuoIkCqvGV5c8Dk09NwI2M2uosZfNWAEgsoi+h2CMz8LYvs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=;
	b=TgLN7UgShiL0bPrd560Y8yq3YMxn56ce+fycWvDy9ieFBHgbqxDp+ZUbpF7d5VZWnBv/
	 n1EuAN/1ym2B/tV2vXW38Ue5eJVYsbEPbNAVa32XT7f2EKKeZZyLOHHrktkWazWwxyd8U
	 yP/QgEQAJTYkJzb3C/xxm0Y7GDuSsDopj1VsMUZ60XWZ5GrIcQj545JlgZvmqOGP0zl5H
	 TseHwushAnvfqyVxvfoG+fy6PA0uxM76sR/8wlzglWVs3ueJsH3/dGS2ZeNc1qikePEr+
	 UcqvHa1LjEHMfJPYCTmzyspL2YW9ZiYq0EBZcvY0K2ms619SnIGc9DJ2pKBBQa/rr9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F6FPlDB2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdmvsS9q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBA7606A327
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBA7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F6FPlDB2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdmvsS9q
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BiTY1569321
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=; b=F6FPlDB2bnfbWZIO
	mWdPeSvND3t6PID6l2kyVD6N8RJKC5oFJaXa/COTDu4dWRO1fKHSKJkUf50ylR79
	4IFTaWHQSa2gywv4sItPlF7XrCs7+vqsW32jzobEsPjCKbc1HZKQ+9lGi8zN3w3k
	bzMbDSgJ8YF1x+kCtTCSu67mzNW61S/gd31KsNm0F5DQ05SswgKCer+Dk4i5nA46
	UiITDoLP1azRrvjTLiaiB6+H9Z0UBf74K+ihw8Uu5cKPlXE/wZ9P275N1QKcra4P
	sMC0vVKk+NP5m2QZs2ctfa/qhziAdNs4XpqzatuoZw5aGNXnwRh3dBh/9JJeg1bT
	Pe9j0w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0f5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:05:59 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so1860115b3a.0
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 02:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242759; x=1797847559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=;
        b=kdmvsS9q2OrvgmM3CzVrA+BK6hHgwegN91VSn2R9ARdQozzLppvOB7BbyoeOIdbBWc
         bCh7LFE5aeHSAsaACI6MwxT4md4fzYb+SQVzFyh71/orlcOpU3PVRV3ksckhSJWPGXkJ
         hLwH4gN9nuqI2mw1Fg7BSZM0s/Ux/hhTjsOVQcS4f0NIBe5sYk0qwJlRaLymov3exhd5
         wycjlIjGAbwcKu8S9U8UGF27wrPD4CapoFtnzwrTBo0SZrinG6UD46Ec3n3r8UBUdfwx
         l3JRH0gvflx2faytJr6m0M+iajPLRQK/PyP8O9TqIE6vtMfrCKKF9lMQXEcfZ6zhvHti
         bHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242759; x=1797847559;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p9nBgfVj1D9VZif9iecljKHQXue79q9sVE/Gp3NaUU4=;
        b=Gv+A5D8WalZeP3vF3aaOpBJLK3q/L85OPZSVN8WdIxP5rK4rX7apr/folBzmULVbHk
         RLdDICifPNZXj8ObNmJdd0qDG/NEZU+5u9H3EbptUF1GtuViJEQjJJxjM3u299x86OPn
         ojJRjYxHvTHxhhWz2OHvS+JuU0xA7cbdD9Uay0jVw9ZbhFbqCG/tn2YGR8XVcANNh8rC
         qcAPkF+VNCbUWtvIXAlEsauuSH3h+CDhuzZ3tyYFnUVa7Ns+WH+xRU5S9mVB2eecT79K
         YQ5I5MqVYPgdX/wkmmEHStiaKKguD8mU/dQ65CjhWKY2t6q04mbHrtNDNRuGdC+V60nl
         CE1Q==
X-Gm-Message-State: AB4q+uFjetnHQN2U/sjpOIdA3XNMwYsOZiGkZNiuinzB2MHzFo2W00eV
	3skC2502mLxjYlahm8xxQ3lTPXasGQXZKKT/cmx4mrmdHxQUHQULLf+rh87rwdHmt7mvFCMZwiS
	hE1kiyoXVY3QzM0VBEkLgQCPLlEQXSuYi2YBdsfHFPd79Z96krY3Lu04I0hn2DQM=
X-Gm-Gg: AZFdTZdxUs1bFMx16yAtAV6rbzS3SxQNZ00X5IwKtxj+rc0gq0Exv2V+Hi/ajAq7a49
	PN2O2v0ERHgljgOwasTUsopWyxVyG+uPielduPO09uecp28ohgSY492JKAFiGHtm6CaXXauenj1
	0uPwp6+CHfmyjsrTy6ITMKrl0MdOxvzgwRuimK9eCylD9lCu5lhISvGAxRUF0RlplS5rnhHtXHH
	8GNWU/bdp30vmvoM57FMh6X2xJQQXJXeRdcrlsDbBzm7RFRuNgxvn81E0l/D6tMNFjEo+r/XQyU
	QXD4zvZX9dx36vZsMVGUZvsNIin3kisnlP1YImFm5rY2SQqOH8Py3UjzhrzQbfRm1wr6cK8FSOk
	9yIxpA1PTiaNbgdwPggtAIxeuoCxcdyLbK3GtOXk8VdEbEpXv0DkfxQGybUzMYpUccGromWSTJn
	tufmW2wMI=
X-Received: by 2002:a05:6a00:430b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8e93ab4f414mr3646312b3a.3.1797242758852;
        Mon, 14 Dec 2026 02:05:58 -0800 (PST)
X-Received: by 2002:a05:6a00:430b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8e93ab4f414mr3646291b3a.3.1797242758196;
        Mon, 14 Dec 2026 02:05:58 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eb6338a59csm2119963b3a.51.2026.12.14.02.05.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:05:57 -0800 (PST)
Message-ID: <f5421f60-969a-422c-99b7-303bebd70b80@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:35:55 +0530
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
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <sashiko-outbox-250165@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-250165@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZpXTddq-S109EHZh9__njRF2AFQ1Ih7u
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbf87 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CC1n7DKhCdwKV4ccp1AA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ZpXTddq-S109EHZh9__njRF2AFQ1Ih7u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX2CA312wFQ6AS
 2pks8M0g2ln92/qV/84TF8FEXr177vea4EGHY4ORRnobhiFTwDqvJmd7eaAVj51PKO8pAMJcx9P
 uy4a48tccJMUjglbZ+lHhxlnn4iTuALzxxXd4EavYuKSEzuGRazIM7mMF9daub8PIVpdlM7Nqjy
 FBBZqvy6rrmZOoP8LqJ0lbqOADRSAMMjGeV52cTH6gZHIeo/hx73PshCxpDhFij3pFUF1MAn31n
 SzCDiv5iV0Jlaes9esNII+Jc0mgROiO/wsGDaezo6QnQwAT1gOoboINRLTxFqG/FEpLQVmxCuNI
 q8wG5YQI3v+2lDCAQ2c4nEh2rPnDj4v/LU0o/urhQ8BmGgNRyRRwq3rPfibxqrh+FXShdgzQuiO
 mpu0/yT+rJ/qr5TLrjupuP/JRPij1P4Gq9RYhJzGyvtgi406EDyl/VG488FDoRzCglDi7vy5HQd
 EH/moPT2HzXslgzc6kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX8/LJSKheYuke
 WCYdIsN24etdOExcBOMtgkbGjlkoz3sEiRYL6JmR4Mlzuo7Zlzdzu+ZUr4Er2S7Shv4ngoL/bWq
 fYnCoghBm00FEkMVDRrBl+gH28GK530=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040


On 04-12-2026 09:41 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dmaengine: qcom: bam_dma: uncached RX FIFO reads when
>    callback_result is NULL
> - [Medium] dmaengine: qcom: bam_dma: dma_rmb() does not order MMIO
>    readl_relaxed()
> --
>
> commit cd588835da7396c54277f73b33e53000bbc1fb9a
> Author: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>
> dmaengine: qcom: bam_dma: report residue for completed RX transfers
>
> This commit adds bam_update_rx_result() to read hardware-written descriptor
> sizes from the RX FIFO on transfer completion and report the unused bytes as
> residue via callback_result.
>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index e62e411dc8f8b..b5d661b9af3df 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
> [ ... ]
>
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
> [Severity: Medium]
> Is dma_rmb() sufficient to order FIFO reads after the readl_relaxed() of
> BAM_P_SW_OFSTS in process_channel_irqs()?
>
> As Documentation/memory-barriers.txt notes, dma_*() barriers do not order
> MMIO accesses.  On 32-bit ARMv7, dma_rmb() emits dmb(osh) instead of the
> dsb() used by readl(), allowing bchan->fifo_virt reads to see stale sizes
> and report a wrong residue to clients like BAM-DMUX.
>
> Also, because process_channel_irqs() calls bam_update_rx_result() inside
> the desc_list loop, the barrier runs once per completed descriptor instead
> of once per channel interrupt.  Using readl() for BAM_P_SW_OFSTS in
> process_channel_irqs() and removing dma_rmb() here addresses both.

Agreed. I will switch the BAM_P_SW_OFSTS read in process_channel_irqs()
to readl() and drop dma_rmb() in v2.

Thanks,
Vishnu

>
>> +
>> +	for (i = 0; i < async_desc->xfer_len; i++) {
>> +		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
>> +		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
>> +						 MAX_DESCRIPTORS].size);
> [Severity: Medium]
> Should bam_update_rx_result() return early when
> !async_desc->vd.tx.callback_result?
>
> bchan->fifo_virt is allocated with dma_alloc_wc(), so this loop does up to
> async_desc->xfer_len uncached reads in hardirq under bchan->vc.lock.
> Existing clients such as QCE crypto set only a plain callback, so
> vd->tx_result is discarded and every RX completion pays this latency hit.

Agreed, I will add this check in v2 so that clients using the plain
callback do not read the FIFO descriptors.

Thanks,
Vishnu

>
