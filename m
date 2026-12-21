Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842637;
	b=tB9M5PdMkxCHlZMkaJ1+lgh7Gatq/MDxF3W75TbTqehhPFkqT3/6ZSlPxFNmfMiG/zIe
	 ZSoU6KZyIxXbL9qHoBVqVnXPqZqE7BPEjKp9GkoZdtIKb3EqwKo9UkcA6yiW5j1DnS3WM
	 Cch/UIA8tTmRS/O/x/mjlNUUUQEQYrb+GVpt0R+ST8gcqxd27XggQquqSahqIZWe8nk++
	 DOfb3k0YnkqPTkJIr1EWBt7N0qpNhMtsWZFAyzqkjTSUpFFy1WZ5paIRn02fxKJBD/pd7
	 /EalQP4lEOlgUWQveC1WiGiSJQgDcjamEmcgJoE5gEtyCFjPqxzNTPliwMEFvBA+xlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
	b=0cnBtrN3T+1ofDx5xZbvq5jOh9Es4zMg8JfJtIXjeVRFNGIWoWvHi0Pu4L1EbkA9ZKIR
	 WRukfu3N4wzVYduB2WKck8UXSCMeIKKsh/tz3IlCPT9VSv0DpE+zgzpHBS+lxmENoyUaF
	 ySvUP0wQbe9H2sh/klDr5lBbulRnH+uMU7TO6Z6GktnmJiD0fmG3vmDMFwkcRsuuZFOVX
	 l5NswRdAjRwKaJmiFJeQYmh97khRRLLO7Fk5PVABCmMUXIWRVNMaVKALd3/xoiG3Wezwi
	 XulPPdQXmpCg8Sv/XB1B9//dLKsx0/GFYuLBNPsJQ4b2c9Ih1vOhaenlKPOuxTqvVGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Rqw6X/sW";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js19Gh+g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D89606A335
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 08:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D89606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rqw6X/sW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js19Gh+g
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pi1f530542
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 08:43:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=; b=Rqw6X/sWSRXtVh8F
	EV52jRebKP0iG42m1iHqZiJXfaVwAZd6G4w4B30ZVODGJZ6DJewMAYy0xWzbTyTo
	WZniMG3Cnxlgtmj34qmGc8f53DzT9Pt5f2JzUtDqRZumSPo6rute6/ziYGQv380I
	wwvatlD0XhJuuzFpoLJP9+Et2CgVl2NtQvSbCDQUShHfHRB6SCeQBIq7c8NSXAWp
	P5BXFIIGySwY2QtcnRWeA4KljXiYiXy11cHqMQXUvbUk4Mqq2NDlseR2MUzOM/rc
	z4p0gKihxMAkI2X/moIF4Klo+NKVP/kRs1VXz8QQjKI2JA0l2U0xeeUqvLU3OGmL
	ev+NOw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgd7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 08:43:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f72c98ec39so5972435ad.1
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 00:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842635; x=1798447435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
        b=Js19Gh+gD7LDlNGD4juFez6J8nYnZVzPO4QbRfG9lLu/2jQO35VgWmsUmnV6OFqkAv
         ysws33/v7/JNrnQFmgJABXkBlIH46MXMRo+5zqVSkNzQHQ/HhvSIvgUbFQFulIJI32eW
         8Xl4p4GGvbU/sI+AIMJEY19l7rGnEhJ6t0v0cLOCPJLJsNqf1qxW2Md1D7jHkiGyohH2
         wAcJVutRkwlKNCYX8p55dr8hweHUXpNuL+uU2M0AAHEuU0YAogHInzUNYJLqQ7OuZtsd
         bB4BlpG04F2pGIUF9EscJBsYSPG6orZllTGP2gfjH+YEHJdHKsGy6wElC/8/nnraGYS8
         VGoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842635; x=1798447435;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
        b=h10stEQHhiTuVzBXZl/t479anclYoFgKXmeGdxrzzkIt9PCnF6sp6tVBkV8IRjYq62
         0WX6ZWN02kF/Dj79GGnTlKgSSBGCuCQCmzWoA1ILedt78YEOkFJTgZc1LckV2yR4aipH
         qm4+c1CN9bnxrfgYgM5TN/cRDy9TNOODzDnHQgJHkk1W9JYkT3nXVIzqlupYsNTgYb2j
         y426BxAEyrYwSNy116o+gApuI64PmKYqmQC5RlCsXA5234VDTrJRH7j1zkwX0FYETLnL
         jalsAMxzjs6LEuDBhALxER/Qt3s4O1Udqh2qXHBVf13e/cM7e3PccTnM2hHjeEJDIsJG
         Dqmw==
X-Forwarded-Encrypted: i=1; AL+hErGdEYnx+t/AFL994bxJJTqdxNZ4Dan7Df3EotQR8mnjnLTwAEfkhoysMMk4DQ+yKogE7lnZgx3ycZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9gQqQbRDVH9WQP5CIH677BBzjmAHn7Bw6cENNugRkM51WWoZR
	/QUpYNWcwepmGD2d0YsL1TLvbB0a42Qnodqz4tykvD/GYj088h/C/hRs2WkgKzZVvjW3txY7RS/
	A7h1Ha1fqsTwBEl2E4IkeQuXLG2OSsHdR/v1zO8p5bzDCygh9SrXK40eH8aRr12pFfz+NQguIvw
	==
X-Gm-Gg: AZFdTZeZLW83qVWq4O2KZ0B2VIcPKnph066LVxGcWnF1GXdJu7v6LnnP1L+SINsRNEp
	vbtcJ5eWAIPs001gIL28VBhtpKFsLYzl+cWg41Eps/JdWn6vZ8/W7jmq/dKsKAS6ofXS4wjQcdT
	dJ2IIWZlPtU3l6/duY5yhBc9YH/8hWc9d9Jnuj1ZSpQuv3p9tLV73DXksaTbqjiazxfDfTrySKt
	gWOhHu3IZbV5liQ5tvU6DWwuFstamADfDT60t1lthSORcZY1yyiRYB7IlI5DB7Zv3b3ULj7uHGa
	b185kszNC13A+3Y0+rqdSTzNwWvrGBP9KIwBk9uqxTLREBU3tc2Pb7HVYEdY3Mo6OZCtOkodnoH
	VZLSw4Xpc0N0h/b3AdbPpXM9YiivgN1BBQdsujYArwvCjFstPWLx14Rgb1uk2ZD9VlQNmMJMFQq
	mSFcXIXJzpgJZVdkanSVh3o7X5UvAIbwgGfTn7h654orM=
X-Received: by 2002:a17:903:1ac5:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f590f1d88emr45397855ad.43.1797842634980;
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
X-Received: by 2002:a17:903:1ac5:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f590f1d88emr45397685ad.43.1797842634506;
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
Received: from [10.133.33.203] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fef5bsm40224525ad.31.2026.12.21.00.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
Message-ID: <dbce2749-383c-4cb7-afe6-4646863761e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:43:49 +0800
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
Subject: Re: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
 <ayFb5HwMU8YN4OKL@SMW015318>
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
In-Reply-To: <ayFb5HwMU8YN4OKL@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX2Rh7dcG5aOmF
 zSbzEVvTbcvzt6BlVIPSBnOG5TNaIi2af+17L1Y+wz3onMSeeOW2PNsZnHq7XAUaANoVIXqglfr
 v2ZeoaCOjThwfe+SICS0RHQy21+ih/pz+pLdIY/+XAu+ZL0qOdAIBD4PDPWyVE/9U01wQFz0I6L
 ldVDIejg35ZLQVFQwKeITdJqkSowlBxdC9W9uGHnJ8V6VSvJ5Qk2Yukp7FR6WQ08lHoMmmlv3h7
 mYnRVCSpaf6oNsSyQU5MCv5XqJ7RDWQ8tDpBrO+8M+SBZW8MpqDJ1hWOdm16Rf+j4qxh7uHDmQs
 tpQy+zYJHWaWgDwfAu2gSz9WcpY+KbWOfwwrs65WrNTqVnOS0ojzu0oOEEeAfDyx3iZpoB2nPi5
 srRkP/r1RTeMgoQindqqgkA9cWVbenq59HviA3k0p8CTSGaE6eUs+X6LOLSeavzVzkKa3pKsdbQ
 ivBVj/LajnXZoHjMOwQ==
X-Proofpoint-GUID: OvA_VmMeaJdn9XXvb32AKyyFbN2eW3fe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXyffVEQ2QrvlT
 QCbOHvbHvj7SirTMB1ftFZM0Y4qN65quMn3xRlI6gltJ+nBUubCWLEoDTEhHrzNFiZfq4sfzJBV
 tQSDi+3oPJHFcS0nfE5v97QldbVNDQ8=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28e6cb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=AtscxtZc88r5OfEIw9oA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: OvA_VmMeaJdn9XXvb32AKyyFbN2eW3fe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024


On 12/15/2026 11:25 PM, Frank Li wrote:
> On Tue, Dec 15, 2026 at 09:01:19AM +0800, Wenjia Zhang wrote:
>> The first issue_pending() call initializes a BAM pipe before advertising
>> its descriptors. Crypto6 needs pipe initialization before peripheral
>> configuration, while data descriptors must only be advertised after that
>> configuration. A client cannot satisfy both requirements through
>> issue_pending() alone.
> there are submit(),  prep_sg() should just do software descriptor work.
>
> you should do,  prep_sg(), config(), submit()  Or
> config(), prep_sg(), submit() for difference purpose.
>
> Frank

|Thanks. I agree that preparation should remain software-only. The v4 
candidate keeps prep_slave_sg() free of hardware initialization. QCE 
already calls dmaengine_submit() after preparing its descriptors. In 
BAM, submission queues the descriptor; it does not enable the pipe. 
Without the early configuration, the first hardware initialization 
occurs in bam_start_dma(), called from issue_pending(). Moving 
submission alone therefore does not provide an enabled pipe before QCE 
configuration. For the Crypto6 path, the sequence we need is: enable the 
BAM pipe -> configure QCE -> issue the BAM data event The candidate 
performs the optional idle-pipe setup through dmaengine_slave_config() 
during powered probe. Each request then prepares and submits its 
descriptors, configures QCE, and calls issue_pending(). The early setup 
does not advertise data or move MMIO into preparation. Thanks, Wenjia|

>> Add an optional peripheral configuration that initializes an allocated,
>> idle pipe without advertising data. Require sleepable context, validate
>> the requested direction and reject busy or incompatible pipe state. Take
>> the runtime PM reference outside the channel spinlock and release it
>> after configuration. Consume the optional configuration synchronously
>> rather than retaining the caller's storage.
>>
>> Clients that do not request early initialization retain the existing
>> behavior. The following QCE change uses this option for Crypto6.
>>
>> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
>>
>> ---
>> Changes in v3:
>> - Add BAM readback and publication-consistent direction validation;
>>    preserve ordinary slave parameters.
>> ---
>>   drivers/dma/qcom/bam_dma.c       | 111 +++++++++++++++++++++++++++++++--------
>>   include/linux/dma/qcom_bam_dma.h |  12 +++++
>>   2 files changed, 102 insertions(+), 21 deletions(-)
>>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index d8d99797c898cbdf052e29189249987e941c787d..6676df845bf971e308a18c6badae69f48452edf7 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -394,6 +394,8 @@ struct bam_chan {
>>   	unsigned short head;		/* start of active descriptor entries */
>>   	unsigned short tail;		/* end of active descriptor entries */
>>
>> +	bool config_initialized;		/* direction fixed by slave config */
>> +	enum dma_transfer_direction config_direction;
>>   	unsigned int initialized;	/* is the channel hw initialized? */
>>   	unsigned int paused;		/* is the channel paused? */
>>   	unsigned int reconfigure;	/* new slave config? */
>> @@ -564,6 +566,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
>>   		val |= P_DIRECTION;
>>
>>   	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
>> +	/* Complete pipe enable before the client programs another device. */
>> +	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
>>
>>   	bchan->initialized = 1;
>>
>> @@ -629,6 +633,7 @@ static void bam_free_chan(struct dma_chan *chan)
>>   	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>>   		bam_reset_channel(bchan);
>>   		bchan->fifo_size = BAM_FIFO_SIZE;
>> +		bchan->config_initialized = false;
>>   	}
>>
>>   	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
>> @@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
>>   	pm_runtime_put_autosuspend(bdev->dev);
>>   }
>>
>> +static int bam_configure_channel(struct bam_chan *bchan,
>> +				 struct dma_slave_config *cfg,
>> +				 const struct bam_fifo_config *fifo)
>> +{
>> +	unsigned int size = fifo && fifo->desc_fifo_size ?
>> +			    fifo->desc_fifo_size : bchan->fifo_size;
>> +	bool initialize = fifo && fifo->initialize;
>> +
>> +	lockdep_assert_held(&bchan->vc.lock);
>> +
>> +	if (size != bchan->fifo_size &&
>> +	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
>> +	     !list_empty(&bchan->vc.desc_issued) ||
>> +	     !list_empty(&bchan->vc.desc_submitted)))
>> +		return -EBUSY;
>> +	if (initialize) {
>> +		if (!bchan->fifo_virt)
>> +			return -ENXIO;
>> +		if (bchan->paused || bchan->head != bchan->tail ||
>> +		    !list_empty(&bchan->desc_list) ||
>> +		    !list_empty(&bchan->vc.desc_allocated) ||
>> +		    !list_empty(&bchan->vc.desc_issued) ||
>> +		    !list_empty(&bchan->vc.desc_submitted))
>> +			return -EBUSY;
>> +		if (bchan->initialized &&
>> +		    (!bchan->config_initialized ||
>> +		     bchan->config_direction != fifo->direction))
>> +			return -EBUSY;
>> +	}
>> +
>> +	/* FIFO and initialization requests do not replace slave parameters. */
>> +	if (!fifo) {
>> +		memcpy(&bchan->slave, cfg, sizeof(*cfg));
>> +		bchan->reconfigure = 1;
>> +	}
>> +	bchan->fifo_size = size;
>> +	if (initialize) {
>> +		if (!bchan->initialized)
>> +			bam_chan_init_hw(bchan, fifo->direction);
>> +		bchan->config_direction = fifo->direction;
>> +		bchan->config_initialized = true;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>>   /**
>>    * bam_slave_config - set slave configuration for channel
>>    * @chan: dma channel
>>    * @cfg: slave configuration
>>    *
>> - * Sets slave configuration for channel
>> - *
>> + * An optional peripheral configuration can initialize an idle pipe before
>> + * the peripheral is programmed. No descriptor is advertised to hardware.
>>    */
>>   static int bam_slave_config(struct dma_chan *chan,
>>   			    struct dma_slave_config *cfg)
>>   {
>>   	const struct bam_fifo_config *fifo = cfg->peripheral_config;
>>   	struct bam_chan *bchan = to_bam_chan(chan);
>> -	unsigned int fifo_size;
>> +	bool initialize;
>> +	int ret;
>>
>>   	if (fifo && cfg->peripheral_size != sizeof(*fifo))
>>   		return -EINVAL;
>> +	initialize = fifo && fifo->initialize;
>>   	if (fifo && fifo->desc_fifo_size &&
>>   	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
>>   		return -EINVAL;
>> +	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
>> +	    fifo->direction != DMA_DEV_TO_MEM)
>> +		return -EINVAL;
>>
>> -	guard(spinlock_irqsave)(&bchan->vc.lock);
>> -
>> -	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
>> -		    bchan->fifo_size;
>> -	if (fifo_size != bchan->fifo_size &&
>> -	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
>> -	     !list_empty(&bchan->vc.desc_issued) ||
>> -	     !list_empty(&bchan->vc.desc_submitted)))
>> -		return -EBUSY;
>> -
>> -	memcpy(&bchan->slave, cfg, sizeof(*cfg));
>> -	/* Do not retain the caller's peripheral configuration storage. */
>> -	bchan->slave.peripheral_config = NULL;
>> -	bchan->slave.peripheral_size = 0;
>> -	bchan->fifo_size = fifo_size;
>> -	bchan->reconfigure = 1;
>> +	if (initialize) {
>> +		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
>> +		if (ret < 0)
>> +			return ret;
>> +	}
>> +	{
>> +		guard(spinlock_irqsave)(&bchan->vc.lock);
>> +		ret = bam_configure_channel(bchan, cfg, fifo);
>> +	}
>> +	if (initialize) {
>> +		pm_runtime_mark_last_busy(bchan->bdev->dev);
>> +		pm_runtime_put_autosuspend(bchan->bdev->dev);
>> +	}
>>
>> -	return 0;
>> +	return ret;
>>   }
>>
>>   /**
>> @@ -714,6 +767,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>>   	struct bam_chan *bchan = to_bam_chan(chan);
>>   	struct bam_device *bdev = bchan->bdev;
>>   	struct bam_async_desc *async_desc;
>> +	struct dma_async_tx_descriptor *tx;
>>   	struct scatterlist *sg;
>>   	u32 i;
>>   	struct bam_desc_hw *desc;
>> @@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>>   		} while (remainder > 0);
>>   	}
>>
>> -	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
>> +	tx = vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
>> +	/*
>> +	 * Once published, desc_allocated prevents an idle initialization.
>> +	 * Recheck under the same lock to catch configuration before publish.
>> +	 */
>> +	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>> +		if (bchan->config_initialized &&
>> +		    direction != bchan->config_direction) {
>> +			list_del(&async_desc->vd.node);
>> +			tx = NULL;
>> +		}
>> +	}
>> +	if (!tx)
>> +		kfree(async_desc);
>> +
>> +	return tx;
>>   }
>>
>>   /**
>> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
>> index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
>> --- a/include/linux/dma/qcom_bam_dma.h
>> +++ b/include/linux/dma/qcom_bam_dma.h
>> @@ -6,6 +6,8 @@
>>   #ifndef _QCOM_BAM_DMA_H
>>   #define _QCOM_BAM_DMA_H
>>
>> +#include <linux/dmaengine.h>
>> +
>>   #include <asm/byteorder.h>
>>
>>   /*
>> @@ -41,12 +43,22 @@ enum bam_command_type {
>>    * struct bam_fifo_config - Per-channel descriptor FIFO configuration
>>    * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
>>    *                 current size. Configure before initializing the channel.
>> + * @initialize: enable an idle pipe during configuration, without a data event
>> + * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
>> + *             DMA_DEV_TO_MEM
>> + *
>> + * Early initialization requires an allocated, idle channel and sleepable
>> + * context. Reconfiguring a pipe for another direction requires releasing it.
>>    *
>>    * Pass through dma_slave_config.peripheral_config with peripheral_size set
>>    * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
>> + * This peripheral-only configuration preserves ordinary slave parameters;
>> + * configure those separately without peripheral_config.
>>    */
>>   struct bam_fifo_config {
>>   	u32 desc_fifo_size;
>> +	bool initialize;
>> +	enum dma_transfer_direction direction;
>>   };
>>
>>   /*
>>
>> --
>> 2.43.0
>>
