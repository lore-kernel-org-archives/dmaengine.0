Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987295;
	b=IXccYxIVwK+Ff9CFw5qgYiRr/+MRSBAi8cg521f73WQdnr7+qZj7LtelespMu81mBW+W
	 qqNrKDDYqYKNcVp5Q8+dKzN5kaiDZgGP734uZXtTgNsu1zJ8mqqS9pRQSQxosqtv6M/nW
	 MJIe7b/xR8IY7Ufkr9ulzOB+P7VMGRGGrf9sWi/ydRAmN4VIxzv4fAPKUyFptXgTMxXLs
	 XbnSxj1M9AZ3Rd39tw0j0g4o8S1Hb2hD8HK2uYwZ94xJaLiXAMZ4DQigzkw3/3rd0A9QZ
	 KGP8Hqvyof73E2O6gEKvd8PqTUx0SZyOs7iV6O/GAt9S0WF5VzZoBnoLPZT+P/cyt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
	b=kwpOaevPkjU2K7sarf5zC46xMqLStQukv7olE7TsSA43qT/mWrwma7J6YDQsx6wV5OKQ
	 7l0Xwogn2DRnPYiaFXVgMEOWwKlea5vLzcn7hjLEaVBPsO+GpXBGz52OLnjJ0GN2v9KRe
	 s5eU3p21IBfhx4M/wV+iIXY0H3DQD5pYRn66ELE09+ISR/SRVJ8zCN/8/aUDz0r2XPsfD
	 p5yJLO9KlTodGXLsOvxkIwDxpWQGvWcthHlZiv+ibUCXKVMkmlg1a2O8BTYuL4ic2fPjd
	 qyZ0b7SJwxiziZB4vHQDDXoDd8hHZGLWNWwr3V/10ADRNKlsqtpmEK/FpVDJt6Wm7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R1TBHSM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d+7JZ/47";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D34E606A327
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 11:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D34E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R1TBHSM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+7JZ/47
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFPr3882434
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=; b=R1TBHSM+M0lW0AAT
	W2XEc1GfT/CuCcbdsheODAjHAKss/Nl6ORA/z68llIKSzNxhZ2NExJSlLCpYbIto
	nqxFH68NVMoL+0Lu7j2GugqR3m4acgXgFk97e+tFYzoWlYEG5KCFakOUmIR4zTsq
	A/L1Tui1S3ZeCApDQtcL/i24KACC0ZKmlER4yf2DVwujtA7CzeQmH4+t6dbvcAE2
	LOcWk4Lk1UrEUigajs22rat24HxFZPPiqUGFt8SfeUa3uGYmmIkb38CKXVB4ZhNz
	awSkZH+aWE7tYMiup8/z/RdB2aYG6+7f4QM82mPSU6dnklNNynF7ejMT6dnN2ROq
	+6mmyg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv11rj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso769882a91.3
        for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987294; x=1797592094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
        b=d+7JZ/47jD6uc/xxvx3/saR2XArvsDU8POQHq92dtLJvhpoD/8kp/8Mixn8SJYXZaJ
         LOsvBPXkKzu41idy5tyluIXjJugZcQTWHZK52qU2x+xWQ7gXzpjLJPuR9UdFC4Gc3ha2
         3cO+Dlhuh4s0TCBrYD1mr0LzPjZYFBU2E2/xwocsEyucYI7f2g5XE1mgVZCsnwOztHJv
         YysySkqP4y5aZtowRlEpnooNXXVwa1Fzdrn0pV6tlQ2oG/D8H5Na+LoA+UCSOy1nFrwv
         cbgcPzuglcdRaqtXgossLAguhTOwEaYyE/E6PxDCWHF9Ri6nd+J/UXuiXjqIMMkp9aSw
         IQbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987294; x=1797592094;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
        b=TO0jov1+1jnMW1fxRCC3pc9UMHYN/NwE+hJn2tXSioCtc+plL6utcaO1/MohCbnVkb
         +Od9TQ3hoXwpQ0FMzrIYTUdtRsQNGt7bN/W+22ADRZ5Z/jA0S27EZW7uLMcPdmuW5mCB
         NxNiXjzuGtlFTntGMUD9yLX3RoAylYW8y3U7F16qbL5taedchiQVjdpP0canI2FOX3vR
         D8ugUWa6+DbnIMTEwYtz7VBnqJrcixl4Judtj/LtfmqZ1Id7oTFsa866b2+0oWBQSaMP
         c4Yr7kCsaoJ/8zKVGyZE3uEiN6iMC4t71v7wHACDBTcxnDYwCPlBQwk+i2QORgIZj8sk
         15tA==
X-Forwarded-Encrypted: i=1; AL+hErECqQ9ogwuXgWsy3wtEZKW82hHqkDrexu5AbF0w3nLQOWgfR2/A1rVtZGx5ICv6Nupjilh8LKELZWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWNtfvgFn22RZjJ+ioYZkpI0urrjRL1npJu6KoLHKAuKPqZBkV
	mWfPjxg9zl2v32cJC8dmk4kdnIoPOIqkd7DCBia2I+vZNN8HOxlmsqpD+nTrpLGjd7brh70hi9y
	rdpPy5DpHm6Ea1flYeT2O89YYOhCh9KP/X2MxDa6k5rnXARL5qgDzN+2IsmsqAVI=
X-Gm-Gg: AZFdTZcpIlp6e/6yvRqSZZ4EnoYIxoiVqm1LSORKiw7tdFli5LOQ7xVtZUN0Ttw0w//
	BqpTTJlsmMBlaHMJ/q+aafBguFnT6kvsEjGyVDfZ9biniJpaUdj+KUawEiiWdGSSgt7JHK60cu0
	UXKP82AKq0eL2KSkYSfGdBwlS1OZ5h0CuQdfcQOlQOXAsId3oY/n9GsluQhHYo/1jgI286pELcf
	ZUBqjmxD39YD/wk3mR8gmQffxVSq3D5TXiwE4I3PQdSpNmSbH6En4ZvEksvewHPbXodfkLeze/+
	EPqER7EqaamE5311rC9xp21RnfeAT1u6XTCZpSpBHlNPMkLIqv4oi6naN5D3YpQB9pI8XizQfDW
	YApZ8OgOBGgAZHvCbUSL56Z2cSSU/BAQlZv1SrjbGrCVuD5xzs18Z8OD7vKHqNI4V+b68jG9SO+
	YZqxEZkh0=
X-Received: by 2002:a17:90b:4e8f:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b8ba7fcdddmr1813095a91.37.1796987293467;
        Fri, 11 Dec 2026 03:08:13 -0800 (PST)
X-Received: by 2002:a17:90b:4e8f:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b8ba7fcdddmr1813064a91.37.1796987292939;
        Fri, 11 Dec 2026 03:08:12 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf487facsm3207893a91.5.2026.12.11.03.08.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:12 -0800 (PST)
Message-ID: <77c5008b-87a3-40a4-8b28-ca54fc500e96@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:38:06 +0530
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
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
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
 <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
 <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: vnbDk8OAJhh1F-kDNDoW7FKKNCi2m16w
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bd99e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=0GLngEZdF33bXnjAhpcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX6BP2Tk8ZAau6
 kRghtCSxrRQgzsDaJbtvbkW0X8vLAITE87Xjj8m0cu1I/98V2hZ9W6ZwX17hU54dv4FR+5rYM/k
 GIbcO3EZUoBo3L3Tll9xZ9tXUYOkbCHtRFVYGVIKmY5pH0wKd3vDoP3mpHzdaW5tNPJ1O4HS4Cq
 q9RbthTVm+wgfTtj7Fvs7O5OLlcKueHjqRv5e0+mnQY49Jfa/AEBqeaxD5jP+pqC/Efl0hoMF5z
 0onw2SlhDyixvdniTEw3BRVa8tBibnKql0AwG2Rz1CMcb73Z9XYX1IDjZuu4/6oWAIq7q3vB41e
 1Kl4dQYJXWYERjPewqWtEBWKzzQEZv7LRv4oFh0IhXoCIAyHZwIOPMW5MnYPYtaR1KO1f0n7Re7
 Z5lKQgip0ZrkxEds56MjdfiGvBREzPCyAB47F8gGXWO0v8fNOkez6yZOBUjwVotnVVf1Qdhxy1I
 83ZIhUB54+yPX8eatiQ==
X-Proofpoint-ORIG-GUID: vnbDk8OAJhh1F-kDNDoW7FKKNCi2m16w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfXwe8Z2FhXfUAJ
 ORm89b084Ph+JAJmAII5j678FoSrtwcgv5KeWs81B5sWh8gclOiWHsU+1ahoxOS3GkZykghj5F6
 N3fD9ZOFA+Y7fTJiHe8CVGLHgfD6+Sc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110044


On 11-12-2026 04:24 pm, Loic Poulain wrote:
> On Fri, Dec 11, 2026 at 11:36 AM Vishnu Santhosh
> <vishnu.santhosh@oss.qualcomm.com> wrote:
>>
>> On 04-12-2026 12:52 am, Loic Poulain wrote:
>>> Hi Vishnu,
>>>
>>> On Thu, Dec 3, 2026 at 5:11 PM Vishnu Santhosh
>>> <vishnu.santhosh@oss.qualcomm.com> wrote:
>>>> Newer modem firmware can use QMAP to carry several data connections over
>>>> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
>>>> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
>>>> bit 1 is set in the signal byte of the OPEN command it receives. The
>>>> driver always sends 0, so QMAP stays disabled.
>>>>
>>>> The modem sets the same bit in its own OPEN command if it supports QMAP.
>>>> Remember the bit for each channel and set it in the OPEN command sent to
>>>> the modem. The modem always opens a channel before its network interface
>>>> is created, so the bit is known by the time ndo_open() sends the OPEN
>>>> command. Firmware that does not set the bit is not affected.
>>> How the user side knows it has to use QMAP/RMNET vs using the
>>> interface as raw IP.
>> Checked with our ModemManager team on how this is handled in userspace:
>> ModemManager selects between QMAP and Raw-IP based on the multiplex
>> property in MMSimpleConnectProperties [1] (for example,
>> mmcli -m any --simple-connect="apn=<apn>,multiplex=required", or via the
>> driver default in ModemManager).
>>
>> When multiplexing is enabled, ModemManager configures QMAP on the modem
>> via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
>> otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
>> the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
>> but does not switch the channel away from Raw-IP on its own.
> So, does this mean that a channel opened with BAM_DMUX_OPEN_QMAP can
> send and receive both raw IP and QMAP payloads?
> If so, please clarify this in the commit message and/or an inline comment.
>
> Regards,
> Loic

Yes, the channel can still carry either Raw-IP or QMAP payloads
depending on the data format configured by userspace (e.g.
ModemManager). I will clarify this in the commit message and inline
comment in v2.

Thanks,
Vishnu

>
>
>> [1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-glib/MMSimpleConnectProperties.html
>>
>> Thanks,
>> Vishnu
>>
>>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>>>> ---
>>>>    drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>>>>    1 file changed, 11 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>>>> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
>>>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>>>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>>>> @@ -32,6 +32,9 @@
>>>>    #define BAM_DMUX_HDR_MAGIC             0x33fc
>>>>    #define BAM_DMUX_LEN_FROM_DMA          0xffff
>>>>
>>>> +/* Signal bits in OPEN commands */
>>>> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
>>> It would be good to make the name reflect the field this bit belongs to.
>>> Perhaps BAM_DMUX_OPEN_SIG_QMAP
>> Agreed on including SIG in the name. As Stephan pointed out on this
>> patch, bit 1 of the signal field is the dynamic MTU bit
>> (DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
>> using QMAP and 0xffff-length packets. I will rename the macro to
>> BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
>> MTU support is added in the future. Does that look fine to you?
>>
>> Thanks,
>> Vishnu
>>
>>>> +
>>>>    #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>>>>    #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>>>>
>>>> @@ -90,6 +93,7 @@ struct bam_dmux {
>>>>           struct work_struct tx_wakeup_work;
>>>>
>>>>           DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
>>>> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>>>>           struct work_struct register_netdev_work;
>>>>           struct net_device *netdevs[BAM_DMUX_NUM_CH];
>>>>    };
>>>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>>>           hdr->magic = BAM_DMUX_HDR_MAGIC;
>>>>           hdr->cmd = cmd;
>>>>           hdr->ch = bndev->ch;
>>>> +       if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>>>> +               hdr->signal = BAM_DMUX_OPEN_QMAP;
>>>>
>>>>           skb_dma = bam_dmux_tx_queue(dmux, skb);
>>>>           if (!skb_dma) {
>>>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>>>    {
>>>>           struct net_device *netdev = dmux->netdevs[hdr->ch];
>>>>
>>>> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>>>> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>>>> +               hdr->signal);
>>>>
>>>>           if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>>>                   dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>>>                   return;
>>>>           }
>>>>
>>>> +       /* Use QMAP on our side of the channel only if the remote supports it */
>>>> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
>>>> +
>>>>           if (netdev) {
>>>>                   netif_device_attach(netdev);
>>>>           } else {
>>>>
>>>> --
>>>> 2.34.1
>>>>
