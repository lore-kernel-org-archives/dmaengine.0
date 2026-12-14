Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242258;
	b=ZglWBs83cIdQnOgoJlg7l1Ps0hRIrcKoSQRIpOfDBgJovI3AcGAT/eE7JFJ5OJgjZw8g
	 nKQ8IIxxPJFYtnJz73J7ufy3Rp9PVSst1RsqbASNgoPwC9TeUi3YjNA4le19g+lRYPF1w
	 s1RS3yYwxPVvr+nKMZQppeM0Jk0EvjdqZkMGGRpH5ZDpKXFYSdhND4NOvZkrY7j7ZH9Ho
	 OXegSqcty640Dv/ypu3wjG8WZDI9IFC27kwCPCdnDiE4j/iF5LEvRw7yT2gqCgl0R7vpS
	 nc0BQH57uo44jvxDQnRBwik7t69kGGAvuTBxng2Mj/Yc7E7Mx3cg6YYr8yQSrk3rJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
	b=GYFrEk9wq7/FjdG4L329OYONHcfJb1z3AtmsGnzePu0c8QM6dvytkAYgkTxHCHvghCiF
	 m5GA5gMP1UhIQ2qjF8TF1mvGQrnWusnpcsiZThzr4n5yPYx4JeRc8uftpThQexnDnhe5p
	 h7K4Biy1rRoIiccp9Q0OpUMa2s7VvndU5eV29fgWOLPn/3rh9rw9MPD8Wtqp5MuFGf9Gq
	 aZximiI2ou6bqcYUDPNMPuCbgFxP4AIgZiiwMyoUg9+uuIfhUy/ys27m4EnpjRLnoNcFH
	 1YxGLHFAmjduE9Ft+2SsszJgsxHOq2v+ctfDEdrB1dBx37gOY2/VgsxwxhbjYOn6mmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYrBq2ad;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SLsy4h4R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E7606A33E
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8E7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYrBq2ad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SLsy4h4R
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VAMV3409004
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=; b=SYrBq2adN/iEFdMM
	fhrZBamulwMqZ9rF4Nq/cdIFZyqJu3VNqyq7m60L/EbR3AUcI3LfTcL595jNmxmC
	0hZMXapJgXOzWzasrCY0U+rJipcGL1uYBkj/wt7ymSk8GaEPqdx5kjipwlesQE/O
	ZK5T/QfGEQVNJeQ4iskaOOzMe6IP4Tj3e1cNB2kV29HxItR9cuVQIMO5+6iLezTE
	6MOXpYJeDvf1tyJzCyes9AwKqRTVCE5MBs3UW8SijBHWy5iyCPHbUhpziSFN9rcg
	Rje/2JBQ9jvNUS9Rz6qZbIfm3IfSMX0+8FFWn17s9fR3sosL86LpbZwh/4FUM2/x
	T9tnHQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqwdbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso13114185ad.2
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 01:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242256; x=1797847056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
        b=SLsy4h4R456NPAZSg2+LUU8mvbuG0OO35tmwA8ngReBR+9SYjcsL169X2NhTLuM0AL
         G0Vsv7Ykg7AvhMvt5I1CD6afpI0T9RfNGG+Is9OqzJDt4fcwGHDCBcBLgqC7kufnwpQ6
         k27Usl3Wccz+w/OtI3ThNqAUJYGFFrYomqqNigbTupwAH30WkBIoSBiNQ3a9Rnn/hB/G
         5tatHzzVznqB0E8VVf5cEqntXZHP4k4BrSXuRLl230/smk5xPvosvwOBfNdzWsgT2MOj
         WZ/YtM9WYnHV67il/mRsNHr+q/Cp4qbzTMBRMM6H9sI/iJ5XQb+MJRXV6Bw7fJCJ5k89
         XdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242256; x=1797847056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
        b=MRyCpZQno4g5mVyOYCZcngKc8/kk/ivc7OxqO1plSomYUcvvhOFeRtfrVy4XLUU2+H
         nDcSQbwT6fO+Ioogvjlxd39Sl4ArFY8/ebWLiSUM+siSlwS0Ajydlny/IIjX+XL7+Z8j
         D+rJFuap40tm53N6ZWhQ5pl4m75Ram/bhJwFL8zRn101YpMa+oTe3hpoT9BVupI66xTH
         uaGyr9yQVCiENPl8BnG/mI3bvCtDmZH5qUYnARUlNgfWedjeraRhVMgh1wXlI+LGm3y0
         +pjUljUmYm0AHtgeJQLF51d8UerKF8SmYWX4tiB6d0TxvE+RN1KVAS54ACAQ56r9Ek2K
         M7Zw==
X-Forwarded-Encrypted: i=1; AL+hErEwEZSrxKK1o9p8iW8sVqVobIWt3GH6jELMQXu6weDkTSF+4ERne7ufKKghOu1e5jfiHXTRSZf2RRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSsImwsEEkd/Zz+/hNxzwR33A/booBbY9f3aY5GgJ+Us8dCuY6
	ih947QNNs1P22GtWSxOK3NfUh2NS9RMDGryVhOMKK86MMc2lffAqmx8Nao+ureGIhou6nwUJk1F
	WDlpkEevK3j0nEZh5AjSkjY9cfDEmxdGxyphh5W8ReWqssDivD40dBxbFe9guRdg=
X-Gm-Gg: AZFdTZeO4WgByupS+nlsuC9zLf5JdZiOLqOF4Nve3yHZG71WK41gDyHeO/9EzalycG0
	+8CNkNLUYmCSY3fRKdafP0R3ai8dL+hicQu0Co6MrImCP5Z/PXlNcbDfd1ziUpG+w0VubVluSoT
	aOU7BC7IYLwe/NTizH4jYAQyWrIJOWXjLzSXQBXlDGWlj1x9xue4ASYun86f/A5/1nNqFFdZ04r
	3oPI9Y0Kdu/iI0bT63GEgesCpshCbHb4fhR/QF4sVYvUSYF6mgdH4jta+Vr2gGXYPJpceBhFij5
	kXhwcvFT6yrBUmu/I/oZfLENdxrdCq18hGYEnkXClnQmn8KIFuECoE+G/B+UXUCmORk2dWhlLHN
	RH//1+24jbU/yGSOfwqZZ/+zHkNGE6rx9D28CMFGLkB6J6b34HurtUtMtrrNnvHodViBFvqiR3D
	eBi31eZA==
X-Received: by 2002:a17:902:e84a:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f49f52981bmr55520505ad.19.1797242256073;
        Mon, 14 Dec 2026 01:57:36 -0800 (PST)
X-Received: by 2002:a17:902:e84a:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f49f52981bmr55520325ad.19.1797242255592;
        Mon, 14 Dec 2026 01:57:35 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c75esm37924225ad.61.2026.12.14.01.57.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:57:35 -0800 (PST)
Message-ID: <ebb5dda3-2101-49fc-bd6e-7eec8d97d5e3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:27:28 +0530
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
To: netdev-bot+sashiko@kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, stephan@gerhold.net,
        loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
        johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        deepak.singh@oss.qualcomm.com
References: <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <179640396727.3146.6895938404656144166@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <179640396727.3146.6895938404656144166@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: z2cEpI2HwXYi7qBeuciVWQvtcXdXkoI8
X-Proofpoint-ORIG-GUID: z2cEpI2HwXYi7qBeuciVWQvtcXdXkoI8
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fbd91 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EW3ooy659_MBgHNYVo8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX48REgmCHjf5P
 7qvVNjBScU0veK03PIBHn2MJF+aZBqL0lY2Y8S22dAd4OA1e+jq43kQBpI+Gqii+lo4byJLwAF5
 ngf3etV4rutERBsynazpWoHdbx8TPtA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX5fIGVVJObyL2
 kKA3wVx4+xWEDuDPEDh9pgpESkivSdx8pvLx4NHtO+IrBFhhA1ibAiI0CZ+3y0+1nP0QDyc3Zdl
 Q3OY9r7i1xKgAzwIY39PUX3JnJQkYeoDiJPgiYsfFQm/8hy0lOrXdDIup3s8IPdWzT5RuntxuHn
 MfVHqqo6PHpPyeQZGxfm011s+ZGkz4zPYbXXf/DZV/q+iaT58c4PSwIaXAZgwxN7UikgmPlJI3J
 Qd3y0h86pGClHq6fp1JYG/cW6T75L/U4b/kixxRHiOvJlRCrFqhdLgwVJBElIGRNemdkNLMoTXW
 +PcqElyFll4WIRlvCyUPvznSV0D4YcexmEfwlLAr0CUec35p1VhCKJfdlBroHYKSgSdig9q5DWY
 ZU22bSwbqWUoSVqqB2OwDJUWyM4yfZaEecTRfXphGsChP3419x5cmxmtSSfVpgI05FzH0KXDpnP
 0262H6H5+/kN+/QQGsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039


On 04-12-2026 10:36 pm, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] dmaengine: qcom: bam_dma: dma_rmb() does not order MMIO
>    readl_relaxed()
>
> --
>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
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
>> +
>> +		async_desc->vd.tx_result.residue += expected - received;
>> +	}
>> +}
>> +
>>   /**
>>    * process_channel_irqs - processes the channel interrupts
>>    * @bdev: bam controller
> [Severity: Medium]
> The comment says the FIFO size fields must be read only after the
> BAM_P_SW_OFSTS read. That read in process_channel_irqs() is a
> readl_relaxed(), and dma_rmb() is not specified to order MMIO accesses
> against normal memory.
>
> Documentation/memory-barriers.txt says the dma_*() barriers give no
> ordering guarantees for MMIO. It also says readX() is what you need
> when a device status read must complete before you look at a buffer
> the device has written.
>
> This matters on the platforms that use bam-dmux. On 32-bit ARMv7
> (msm8974, msm8226 and friends) readl() ends in rmb(), which is a dsb.
> dma_rmb() is only dmb(osh). So nothing guarantees the CPU won't see a
> stale pre-transfer size in fifo_virt. It would then compute a wrong
> residue, which for qcom_bam_dmux means a wrong packet length. arm64
> happens to be fine because its __io_ar() is dma_rmb() anyway.
>
> As a side effect, placing the barrier in bam_update_rx_result() issues
> it once per completed async_desc rather than once per interrupt.
>
> Would it be simpler to switch the BAM_P_SW_OFSTS read in
> process_channel_irqs() to readl() and drop the dma_rmb() here? That
> gives the right ordering on both arm and arm64 and costs only one
> barrier per channel per IRQ. An rmb() right after the readl_relaxed()
> would also work, if you prefer to keep the relaxed accessor.

Agreed. I will switch the BAM_P_SW_OFSTS read in process_channel_irqs()
to readl() and drop dma_rmb() in v2.

Thanks,
Vishnu

