Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243392;
	b=p4FZzkyvwZjUTQXZjvstt4rdpITPwo5ZAmiUXXa9xT0yXSXwQVizDz87SgQwHAmD5RA1
	 ehh7vQ1ArgB3TT3Asb85SEfQqJuDqmU76j4ZDEggXmQOOHFL/gUgEYi5eKMwryBhfVTU0
	 kKZkN0ywlz+sH7ZJpppQbHiNrnaMhFxgipij4zMJUoLhHHJPeIf7lUptg+1X0GjtLmBQx
	 9muHMDXsUgM2GTPrupFkB9ogyjEfDZ4WeppKHtNAbME1PrPr93+y6ot9pUApKJbNxjH6y
	 AvwLkERI/loaHa7xJFEuob3CAuVDNpeInuUnrxv8gFiuHLKs9btWKF37OZId+vYCXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EkywlCuKJI8jtEa3ZccbUVwoO1e1zFzHLuwLXQFsJ8E=;
	b=VinhWZrA1ijfA8xegtBgn3ZfCjiy2H23V2xrWiot0vZCUXWENcHlTrfeU//e0Woin/xl
	 mMqHEeaQ7v/pQqUUQPQVEZFJMNlrcoXaJKCDHKrjw61qB98/FZcvLUO8fucBTAsNuPYjA
	 ndLpN6FhOLnyj5CmS//8vwGqizl0d42uquq6hHgTz0Yd21FnusxuOgRqC0pkhZ4auHxDQ
	 l0bQtwjfp5XosaruKUWlU7z79+uyFFbX0G5uSLS0f01FbGJxZHM4Gelh95PWgVH2extvt
	 uoFZO+fVb9cHNalTirXUJkPhoW/pJreVbsk94zrUaoMUKGE0bYs6QsG3QIhhfvxirIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="P/PeQIW6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRxEzrR2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC5B606A327
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC5B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/PeQIW6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRxEzrR2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9FTi71688634
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:16:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkywlCuKJI8jtEa3ZccbUVwoO1e1zFzHLuwLXQFsJ8E=; b=P/PeQIW6awRgY8wO
	l7mKaloT9zEGEesBZURxQRh9S+CAWGuX75AwkUODtlgADanGOesti4Gd/PFGUnOq
	KS+q7jUKcECUcb/6bHxNCNM/kl8NY4N/UgQvtwNQRsXLlKG3lEC81MLsyY0gGgWW
	pziH2OzMpJ0BOvkdcX5dfj1ygZPlT4Sld8qwnlckF0wQAtb/ZjYG7k6cfWchtXEL
	oWj4H1HLJM0z0YH4JU+RgzimiGC54Ut+w8HA4qqEMJuARY7pK0XIMWWRlHhjsawh
	Aq+C1qg2ccu+rHqqN2ll4ZZacuzl5+pGvTzAiaDlBm64ko5yJBcPRk90i+/KTo6x
	Bg0Qdg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu887r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:16:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so47981125ad.0
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 02:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797243389; x=1797848189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkywlCuKJI8jtEa3ZccbUVwoO1e1zFzHLuwLXQFsJ8E=;
        b=WRxEzrR26w1Ml2UV45lgz4fUrHbUO49eWMp9WuloBG40GxoLXdRmbaOMsoaNTpVVnp
         MWh5odsTBj47NTa7xxiv7QJxQBy5MK/gKeKK2h0U6Dq+pwaDLgrW9I7e1s3gMjukv0g9
         XUqV7kcfyBc9bXpB/BK6zuh1IfNYDOeh5FvJKsBdXIhL1N0ZYiXPNRixesD8MZ+/tq5d
         1duzLhV4Nrvq/RYgZKNBOhdII1HPLH/sffbY0pxOU55dotkLPLiPGNElY/tanSh0C9gq
         zR02TLmtKRPQXwRJna2+FLF0K7VTIe7dK5fc236agoSWp88ZvkBzNJrhAYBaZHOTRdjM
         5+Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243389; x=1797848189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkywlCuKJI8jtEa3ZccbUVwoO1e1zFzHLuwLXQFsJ8E=;
        b=lJ2YFJFWsfJYSH0+4FhCOuL/dZYZ+kLa17wiDPnBzz5q8vEl11An5gg3M0uldjHejs
         eDVOl4jmhu9+KWjNdSIqDNYQu+ZnZRWSQ1wsPdO5uwyTsxzBikmDAfdYOV5+avjkl2UQ
         cgrsxJtlRGhOz4n3luJ7HrLjThis/9XoqLKjQgcuRUS5jCDpxI3mc2lekEKQNJmis8/B
         V9lWQLMLGdjUzuyXCtqce/sjNkowEkaDfPOPDLpnkY/5aAoTj9S3g6JR8CtOHdspAxVN
         JqEA1Oyef5tiVvSUHOcaBZzqxXiLYHiiogY69zbt6LOzXwsL7kuOU/JVhP6HvCE5wEbZ
         fJ4w==
X-Gm-Message-State: AB4q+uGb4wrHqT39wsgP3UpNBYhZdqeurKVbsArWnwNaEMk7+z7KSqm4
	MBcshNdn/UsPGdjMoX64TBhFv9MCahyjrkp8fI9rc5UE0T6B7cTkofcfjfWnFqxHWB+2vTG+jvz
	fR5uiqBoeak3JFW2LkOFB1erUIkZCCFZPb0QqFXG2gc6pqDPC1R4z9TXWekhRGN0=
X-Gm-Gg: AZFdTZdc9LH4Zfr2G+or00rNKmpsdkaBeAUV+mcHvEB7vQitwtdBwixFbELJBiy2t+n
	143TuxiFA13GTcVudCv9O2ju5mEGiCADJuemSOB2yI5kqJudvqTdKWKY6qV0+JsEgiKHosiSN4p
	mgv8UCyIi7D66nYarkvUsoVE6jaM2wiikVeooPE9m8JPn+4pdEdS1kuTIvHcUoovIvwu37zowrK
	nAFukXXSxV5COil0c3gq0axM+eNXhL9IewFpDsJ0BKwyay4FQZWUMyZeMBBv3JJ/9BYTn+jH3G9
	hiSfRwAL2FbzvBzoRBu4ZrkBj+NTLuDeQphkXpXbz3O59ydi/OK4sf7EbWeAloNgfQfJepBALDX
	nk4irDxIqHD/gWDhn0ztX/Mk91bCqIY9TrZxDebGvkcx0UcpV+0asCgngPtU/GDavSp2k0o11jI
	ziBYXSaw==
X-Received: by 2002:a17:902:cf42:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f49f57793dmr49572065ad.48.1797243389489;
        Mon, 14 Dec 2026 02:16:29 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f49f57793dmr49571795ad.48.1797243388863;
        Mon, 14 Dec 2026 02:16:28 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b717dcsm39326295ad.48.2026.12.14.02.16.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:16:28 -0800 (PST)
Message-ID: <fff81e44-0296-421e-9911-3f98715db9a0@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:46:25 +0530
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
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <sashiko-outbox-250167@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-250167@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX9OpIAvu68PYo
 xzLijGZ3f61vAVbkyVhx831YUOcuHmD55cNhrZjLUeWg01o5NtxRcGJJMpNVr2NFiKfR1ewPKgd
 OEUc1dc2OuOqZqo/4WwMFoIlCaXSHuT+CpgZguZwnHh3IRQHeMQomsXChxMU/YNBf+iPHeRcoi/
 WgqaKBap928NEvb3X940q0Hw2XDrSgLrlD69PKbGwfmlP6fO2Le0jBOxycMmvmCuwoeQ4x0X2B1
 Px5H+f09+SMGHiWltUPDfRsd0vXsU+9RyLdrXZD34F6M9P2LZDP50GViH7T9ZIOD11SX5UixslH
 XnULyXmN/+9Z8tIJPNL1nU+9cJbKzBGGP0itai7Jldizw2CPgufcG4F4Y61mo/5+eXqXSgLHiLv
 vchS6LdeBIk08UuV62QSX0bxiNybQNYKAlD5y6c60jI37YE+Tme7gBNGqafc7ANvPgxtcpukb42
 vj1ddzjw0Y2NCh6vrWw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fc1fe cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=yhpQA4cfRt0H1_Ql6vAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: lhG5hI5_eBY6m8MgspPFx1Wz5lavf36U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX2N27IHh5vU60
 el+31WLBjeOySgoBx8MLEZTljbqUNYnYTUR0/NW/q5kOjB6nF1KqfLjLnGQtXYB38hJtl8c+fb0
 2t0urqIjQ24/BnlM1/ml9E4NlUgQ8Vo=
X-Proofpoint-GUID: lhG5hI5_eBY6m8MgspPFx1Wz5lavf36U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040


On 04-12-2026 09:41 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] wwan: qcom_bam_dmux: remote_channels published before
>    remote_qmap
> - [Medium] wwan: qcom_bam_dmux: unconditional QMAP OPEN may break Raw-IP
>    userspace
> --
>
> commit 062c491a01057c87d44c5e0253e74c1080c4ce69
> Author: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>
> net: wwan: qcom_bam_dmux: enable QMAP if supported by the modem
>
> This commit records whether the modem sets BAM_DMUX_OPEN_QMAP in each
> channel's OPEN command and sets that bit in outgoing OPEN commands for
> those channels.
>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index a7d05b1b8b123..9e82a30b16a68 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> [ ... ]
>
>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>   	hdr->magic = BAM_DMUX_HDR_MAGIC;
>>   	hdr->cmd = cmd;
>>   	hdr->ch = bndev->ch;
>> +	if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>> +		hdr->signal = BAM_DMUX_OPEN_QMAP;
> [Severity: Medium]
> Can unconditionally setting BAM_DMUX_OPEN_QMAP break existing userspace
> that uses plain Raw-IP directly on wwanX without attaching rmnet?
>
> If QMAP-capable firmware starts QMAP framing as soon as it receives
> BAM_DMUX_OPEN_QMAP rather than waiting for QMI WDA configuration,
> bam_dmux_cmd_data() will tag incoming frames as ETH_P_MAP and drop them
> without an rmnet rx_handler, while TX still sends unframed Raw-IP.
>
> If firmware keeps Raw-IP active until QMI WDA enables QMAP, documenting
> that in the commit message would clarify compatibility; otherwise this
> may need to be gated on rmnet attachment or an opt-in control.

Echoing bit 1 in the BAM-DMUX OPEN command does not switch the channel
framing on its own. The channel continues to carry Raw-IP unless
userspace configures QMAP via QMI WDA. I will clarify this in the
commit message in v2.

Thanks,
Vishnu

>
> [ ... ]
>
>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>   {
>>   	struct net_device *netdev = dmux->netdevs[hdr->ch];
>>   
>> -	dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>> +	dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>> +		hdr->signal);
>>   
>>   	if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>   		dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>   		return;
>>   	}
>>   
>> +	/* Use QMAP on our side of the channel only if the remote supports it */
>> +	assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
> [Severity: Medium]
> Can bam_dmux_send_cmd() miss BAM_DMUX_OPEN_QMAP because remote_channels
> is published before remote_qmap is updated?
>
> When the modem opens multiple channels at startup, an already-running
> bam_dmux_register_netdev_work() scans dmux->remote_channels with
> for_each_set_bit() without locking or acquire ordering:
>
> CPU0 (RX DMA callback)              CPU1 (kworker)
> bam_dmux_cmd_open()                 bam_dmux_register_netdev_work()
>    __test_and_set_bit(ch,
>      dmux->remote_channels)
>                                        for_each_set_bit(ch,
>                                          dmux->remote_channels, ...)
>                                        register_netdev(netdev)
>                                        ...
>                                        bam_dmux_netdev_open()
>                                          bam_dmux_send_cmd()
>                                            test_bit(ch, remote_qmap) == 0
>                                              <-- omits BAM_DMUX_OPEN_QMAP
>    assign_bit(ch,
>      dmux->remote_qmap, ...)
>
> The same reorder can happen on weakly ordered ARM/ARM64 systems because
> neither bitmap update nor for_each_set_bit() provides release/acquire
> ordering.  This leaves QMAP disabled on the channel despite modem
> support.
>
> Testing remote_channels first, updating remote_qmap before setting
> remote_channels, and pairing smp_mb__before_atomic() with smp_rmb() in
> bam_dmux_register_netdev_work() would ensure remote_qmap is visible
> before netdev registration.

bam_dmux_cmd_open() runs in the RX DMA tasklet with interrupts enabled
and updates the bit on the next instruction after setting
remote_channels. Even if register_netdev_work is already running on
another CPU for an earlier channel, alloc_netdev() and register_netdev()
(which acquires rtnl_lock and notifies userspace before ndo_open() can
be called) take orders of magnitude longer and include full memory
barriers, so bam_dmux_netdev_open() cannot observe a stale value.

Thanks,
Vishnu

>
