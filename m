Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986409;
	b=TK3MaQo1BUvQMYT8/Jrk9Y/cms7Ocl4E4EA7s2fllzpbdVqfk75XplTMlkrTaQKlBN+O
	 Yr7/GwgnVQ3BOg08MYIyU3tQP+Gjh2Ib45VTc7IJuzH0iNKujRYAQvIrz9XbhkrqdfhB5
	 gzicI06dEpZLBwNjBQ4FgLBBD2Ww9+FSbFgdhsYirSm2z10GJ+AxSvqEi3KGGH/UH1xPa
	 G4C6uhEIYnAg5on8RQBGl0EX956bJ1AfDACNqJKpHmh+0oK8FT/lLJG+F7h5DIoDh/XcU
	 FNG2ypjM/WKAVyXBctpdA13JaA+9zXk64ZZ+faflc/uzj3ekp5pFrIFzwDWVlWdurhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s0fktNVD9CFIrW0HI67/NEcHchh6mJ6S1okLWP/FCZU=;
	b=5kGnJ8R0SA362qGAp5kcTTxIDhPmyvdAp3Dt4pos7IZYR2XJIy0YC/xD1nIYtMujuQSw
	 7S1jvmV/IPbT3sbLp36O8s6Po2AuLN6onMp7AQM/G5gljQLgQknSPZf+6HQB3MkY5IpmR
	 5e3JPPhbydDHKfq+9xX8++t30vDoS/kiRIaac33EgS/CCrte3fCmPqMxzYBe2LDARLizw
	 xKm+7zO2or/UoV/AxII5BuEPsfJGtwm1sLarYyY+CVuYObN2xrgarko+KxTfJcIuk2Fka
	 i0NZlfeT4ZPsuRMekyENh/YOK/zputCWHvfJaIzLGurgh5ApxS2DESyENGxwBiBu7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWCIlJnQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5bU4+lT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18855606A32E
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 10:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18855606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWCIlJnQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5bU4+lT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDrK1483945
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 10:53:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s0fktNVD9CFIrW0HI67/NEcHchh6mJ6S1okLWP/FCZU=; b=HWCIlJnQT2HrCAJe
	BEJUxT8k/x+hn3S8cN+JmX2BfLwShL/kH3x1RANEDpcVwEzsnoNWszpsRCdfHfrV
	8o1W0FE2leP9bgKAbxUJZWQYmkzEW6e/G0D1mwAs9ZUsWFiOV6+GuVU9WBwEgFnV
	dOegZvCn7JWYuuxMYfgl63GGsSQ9mdbhk/JQnM/Ig0g2fDMT5CjlWF3+Vy6pAJpT
	FjDnOMawo/cIxRLZGFJyREh3JLr8lLfLTlEhMB617f3yVrayHOHWDPvUNJqCPRp0
	btMi2zR7//8I7KKQcayWhFgd276+HhazeuOts7yq2ArYW7TOOXN7EGst00IL+dmA
	ji2l3g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgxmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 10:53:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso675328a91.0
        for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 02:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986407; x=1797591207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s0fktNVD9CFIrW0HI67/NEcHchh6mJ6S1okLWP/FCZU=;
        b=i5bU4+lTy3EjZ94InGF4SaTNvbQymUQlWQ1rAI85Gh8qI9ili1K8EjgjTreUwNAc8H
         slB5OEBAlw04Exsx5EZQRysrwIHkBSDR/Y/sLEgl4uwklLFeVcwXJD4BoIx9OTdtwpUP
         RI26zxdB2CCY9q9qrkDcm7Sy1PeP449y3JJA8tMS+pjZKULKZE4BsmQNRBqhA9E9DDRO
         +J+ye5I9QWI6Fv5NF02yYIpeZyMTrQMjIz+5WJhy9KSuzxUpgL2VdF+uRjU7CR0v4lgQ
         B3j/LobdA7uqcCpR/QdyDqWFUHO9prepfFtRp66NEz6AmUJyK0XvieO1FelF2a0HjjeK
         yi4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986407; x=1797591207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0fktNVD9CFIrW0HI67/NEcHchh6mJ6S1okLWP/FCZU=;
        b=BK2Bzob61o2QqQ9Iikj5scfJxGFNk06+h49YeOm+bM29mTkaw9xEz6UO2tDzqjYex0
         aIexIxwINTuzhzObFYGeDGSkT6Q6LSDAaqqtIGJXQcGWWZsQcR3q4aXTXCwpQuLPLVjn
         A7FAs5h0xcsAk/B5XPTsIg1FNUZWdzXjtQJJkr5C0P6Wtv5X2n6C2LuLdpTJIHTTThhS
         KxABn7tKAkzR91IHQV7JPLJqK6fcu+pwcf9ayXKDOzn50GzjjIK/kxSXkk/ub/b4aCgF
         6WU26shqcsihem8B8hz9ejFc/Y4wsjoZMJBu4oJVdimRrVJt8rJRoXaoABUCDAcRqwj6
         2y2w==
X-Forwarded-Encrypted: i=1; AL+hErG+wBdw/0n8tTnsKxxDAjqic6N/OEeYQqX7FXSd74kJZCQlrFqe1Hny8oZRrN4T2SuZiampu4Iek60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ+c3zUQyLenG6grcvALrzp0F4qYj/+scocIuddxfCoyjZtR77
	CKPXcX6cP2qpfjzx5bVvDhLtC2OaXCRSy1QRxpIhUU2kq2oE+DWSOcLhObbMOUoMyJ7Imf7A23j
	CDOfkOZy4tDLHu9z0ylSa6DFDylx0u6og6HqnDLoSi/6ffOphZJHI2CZ/QowI+Oc=
X-Gm-Gg: AZFdTZcuU1i6D5+SifJLUHGbiIYOBO6V79kErD4k26mQ3Be6XyxRkNs49n5qu9wl9M8
	rfhco2rRxwFaTwIexEHmu8BEscZnuGZao1q/EgaSifRiROBvYtCrRXhfohce0P32N74b5eGHsXj
	hFSci1wvEG2EVaI9MD4VRm16HN0a399SSMH6Ne0JeJLI9d7HTwGqVjucSABiQky60urIK724tLm
	ul2UdLuuu84k1ti7PAN90R4bWhsuOJ3LakHBI/ovDYYd+CIAvdwqNV98jI8bRzFQoGOtmS8knkl
	h7PuEHrzQU9U9HYMeplVm3k9poqjj4SjFu5uOtq4aWQ3QKCGQYoaqLqbDgJuIubD038A3qGWyWM
	iat6adAPp2eiiATkLI5HF9mTxTUnJaL6+iJ5bYd8tYWwSWy45Vw+Ua5HGEUl3jNQp4MoYS8uiHs
	8ZlEP3lg==
X-Received: by 2002:a17:90a:ec84:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8c2fbff6amr733367a91.28.1796986406345;
        Fri, 11 Dec 2026 02:53:26 -0800 (PST)
X-Received: by 2002:a17:90a:ec84:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8c2fbff6amr733353a91.28.1796986405730;
        Fri, 11 Dec 2026 02:53:25 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm1839831a91.0.2026.12.11.02.53.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:53:25 -0800 (PST)
Message-ID: <d62ae9ba-c4af-40ff-86b2-0b94fb4a8a22@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:19 +0530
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
To: Stephan Gerhold <stephan.gerhold@linaro.org>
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
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <axKZCkHIHOrF99GO@linaro.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axKZCkHIHOrF99GO@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Kh0QlM7UJ-q3hhN-O89TZ_9inm_B_TQ4
X-Proofpoint-ORIG-GUID: Kh0QlM7UJ-q3hhN-O89TZ_9inm_B_TQ4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4QhOwe8l56EC
 XeFzSIjrwVoFCka6IWXRWaKkTviJJWKEk8Va4DDv46ch/og9JGStzTJUBu5biQFnNJy9U3iSgXs
 0qAKdKy6xPKKXcsLLLJXtCwWkpyiXp1N29Klh7nB9ljkExfAJBROqMzJPGz5Cb5Dg5HDQKTLtLB
 ylpe07qGX+iUg2ZQzbQeBBkxgeJVAX3v0g9h1EodCVdeq71O8b+l+IPVtC8yT/a9C9qz+1Pigdt
 yHL5747WQ74GVxLn/WkThj+cnzV0cNDX3BPN/bhuGDc3Vv2HuzbhaXEDymJwze4PbyeYxt0pM7G
 2ickvvxT/YgbnKxXxSY+iyI8eKs6qzzNdo4qinb0cjh4W3SOmAJoEXyjrlWA9XprBKNKLKzG5R/
 mkBY7ucC9zix8v/BEC0XOGl71XuDx2n2Hcl5YyPvn4ZwwH1had4EMtvsf+dGiVLormGW1dyiJ7u
 NKL4wa07G871UJBpX4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8QAfIx03d62T
 lVacwp8zwlmwYwvo0h7aWM/RhG02Hrs9uyZkx6YmNTsdwUgAxp3OH2h6MYRLkbj0NajmFO1qSWd
 5tpSrnBe4fKdWJEWYpvKOrg7bngU6l4=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd628 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8 a=tihkD7QvZa91P9PE79wA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043


On 04-12-2026 04:12 pm, Stephan Gerhold wrote:
> On Thu, Dec 03, 2026 at 09:40:54PM +0530, Vishnu Santhosh wrote:
>> Newer modem firmware can use QMAP to carry several data connections over
>> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
>> BAM-DMUX network interfaces.
> Nitpick: "Newer" is a quite ambiguous term here. Most MSM8916 from 2015
> (11 years ago) already support QMAP. I think I only had a single device
> with an old modem firmware from 2014 that did not support that yet.
>
> The reason I never added support for QMAP is that BAM-DMUX itself
> already supports multiple data connections through its channels, so that
> alone is not a reason to use the more complex QMAP approach. What you
> might gain is support for aggregation/flow control that are also
> implemented in the rmnet driver, although I don't remember if I was able
> to determine back then if this is actually functional on BAM-DMUX
> platforms (it's been 6 years since I tried).
>
> Please add a motivation to the commit message to explain what we really
> gain in practice from enabling this feature.

On Shikra, the modem firmware only opens a single BAM-DMUX channel
(wwan0). On the AP side, userspace (ModemManager) separates the modem
representation from the PDN representation: wwan0 represents the single
connected modem, while rmnet virtual interfaces (qmapmux0, qmapmux1, ...)
on top of wwan0 represent the individual PDNs camped on that modem.
That is why only wwan0 is used and QMAP is needed for multiple PDNs.

Thanks,
Vishnu

>> The modem only enables QMAP on a channel if
>> bit 1 is set in the signal byte of the OPEN command it receives. The
>> driver always sends 0, so QMAP stays disabled.
>>
>> The modem sets the same bit in its own OPEN command if it supports QMAP.
>> Remember the bit for each channel and set it in the OPEN command sent to
>> the modem. The modem always opens a channel before its network interface
>> is created, so the bit is known by the time ndo_open() sends the OPEN
>> command. Firmware that does not set the bit is not affected.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>>   1 file changed, 11 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>> @@ -32,6 +32,9 @@
>>   #define BAM_DMUX_HDR_MAGIC		0x33fc
>>   #define BAM_DMUX_LEN_FROM_DMA		0xffff
>>   
>> +/* Signal bits in OPEN commands */
>> +#define BAM_DMUX_OPEN_QMAP		BIT(1)
>> +
> The downstream bam_dmux driver calls this bit "DYNAMIC_MTU_MASK" and
> it's a bit more involved than just a simple "QMAP" signal [1]. It's used
> for some kind of dynamic MTU negotiation feature where both sides
> dynamically negotiate the MTU/buffer sizes, once statically during OPEN
> and technically also dynamically later on new DATA packets.
>
> I recall that signaling this bit is required for QMAP to work, but is
> only indirectly related to it. Based on your patch, it's not clear to me
> if this feature was simplified for Shikra or you have intentionally
> implemented it only partially with no reference to the dynamic MTU
> feature.
>
> Please explain the impact/applicability for older platforms in the
> commit message.
>
> Thanks,
> Stephan
>
> [1]: https://git.codelinaro.org/clo/la/kernel/msm-4.9/-/blob/dd6b65e15999156292e8108ec45062a419bbe98a/drivers/soc/qcom/bam_dmux.c#L1006-L1062

In downstream [1][2], bit 1 (DYNAMIC_MTU_MASK) and the 0xffff payload
length handling were added together as the dynamic MTU feature. In the
OPEN signal byte, bit 1 enables the feature, bits [5:4] encode the RX
ring buffer count (0 = 32, 1 = 64, 2 = 128, 3 = 256), and bits [7:6]
encode the buffer size (0 = 2 KiB, 1 = 4 KiB, 2 = 8 KiB, 3 = 16 KiB).

Even in downstream, the default configuration without a larger DT MTU is
32 buffers of 2 KiB, for which create_open_signal() sends 0x02 (bit 1
set, bits [7:4] = 0). Since our immediate requirement on Shikra is QMAP
and 2 KiB buffers are sufficient for it, this patch intentionally
implements only the baseline 0x02 OPEN handshake, omitting optional
> 2 KiB buffer negotiation and runtime RX ring reallocation for now. The
modem requires bit 1 in OPEN before it allows QMAP and 0xffff-length
packets. Support for larger negotiated buffer sizes (4K/8K/16K) can be
added in a follow-up series when the requirement comes in.

On older platforms (such as MSM8916) whose firmware sets bit 1, echoing
0x02 keeps the existing 32 x 2 KiB buffer configuration, and Raw-IP
continues to work as before unless userspace enables QMAP via QMI WDA.

I will explain this in the commit message in v2.

[1] https://git.codelinaro.org/clo/la/kernel/msm-3.10/-/commit/c7001b823881
[2] https://git.codelinaro.org/clo/la/kernel/msm-3.10/-/commit/9f2b59a68fc7

Thanks,
Vishnu

