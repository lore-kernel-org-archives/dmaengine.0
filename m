Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416562;
	b=1IOVdhMN2/Ma4gZ2GCCfb7XysdH6tQ0XAPjMJy7bBAMoi1M4z6Ob7AN3pkQNyyUizo9d
	 oCfJHMO4vniQeaTG/HzqshC3ik4F5lgbGzPSez7Ymwyf4Yoc0kYaUaqIKzkk+oyd3EY4x
	 gZS36l4LDxCwysH6CcIYX4YGUYqXwzCmW7KBbC56r+dQY1yjxwr7XvupyouBW0wYHUvAD
	 U1opaYttHo2XWKL7y0yg30OZ/bGX2fQmC8rCK1zQZxuS0719PIP6K/szdHtIxvusjjIuH
	 KQWCStUvmGqjo7McHc6F2ZYkK4YF7lYx5l5YwjvgNfLRvq6eHZJXiXJMV5q252xXAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
	b=QUtzyeks3lQsvUa7QcCwIHPGdxfns2eJlq+CpUsxXS5bDV4My4MzvONic5dhJ12ZcPm4
	 G+5T2I/71sBJ+HPn5sra/XPycVfrD7InJLoBER32B+5qaWcNlOPMsJxCfEsy5EDlwtyVV
	 AwKlbfRkdyUC77M+Ju3gFxkB2IFpOoaBzOV27kcuNDYH1rOPD5R0OEaPAqUfn2TKa8msX
	 sTVfYI0FVcHHYk9L++qjXKt+KVkRIs9HeowOOSKCtzW2CVmqwNUs2tSAtAluVCX5bcaYq
	 MhcFAhHBYiq1/RRtYRzwUb7Bnjc+M6W7MKjQ6tP6sik9Wp5xSLRACPzGuee5i4Kcowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66285606A68F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66285606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Awa53435772
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=; b=nRRaVz4SYdQq519n
	obuc32avrjscL5B9Tny3vBA/8s6GaIYCgG12gguZqbx9mlOjAOoydPxYCLrNs9Sm
	EhLw+lHNywv8j6dgRRaWxYLqgT9eR3Dl3ETmsG1/kp2PkKs2eyof7y+a2gxqkAxe
	pzgK/f2fYOuRAy/opmghRzJXqhEjvM52NPASaEPx4g+2zDb/wnB3uFfZu/QNFrM5
	fykbhcfX2+VHbWUMxJJYo/q6LsB8eoaJkoVoCjQx30JURG28Sb+0Tviof6fsBT0i
	0mZhnABO+rpCC2p1v1GS5NoZcWoN6/eTpkB9GxWDr54CciobFp9AHqhARF3yOZ6r
	Vi5fRQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh24k9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9243e09e167so720036d6.1
        for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 02:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416561; x=1798021361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=WuoyEMJsvfAAa/TAbebVF7ZVtllW3MGlBqf+YS6xWJedNvaaDC3qVg92Xu8vP2L3qy
         ZuqsBYzJP124/A4O6Sf/q4JykqqUXaz3/s5E6jkZQVmCuCko2FFIuQdpVDtLmusSHq6P
         LoICywvdIfXySZMzL4E1n5Ljj+3Ymb8Twp4LuxqF/sazuOISe0WaRV1FuL+nsaQbsDSC
         0bA8KTdxoTq/PYyFbXebtX/OVxf0KONwT/nFpXonpUJXfb1h4+5rB83fHOtS+gZtnhW3
         nwxptlezbQ4NMdabX7WN6hFpLjdSeiOMQoLAqFfaNzp6ocGvWqqwkGmKDwI5xnBMLPkE
         oong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416561; x=1798021361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=HfdmEUdCBYN7MSXxcPx+b0DL9W7MzgAUD5k/p17BE2f+8lJrLxwk/31+5Dnm3OEyIk
         c6/9MWnDnTTqIcGo5vb5Tw21S33k7Cj9hYjh5QqHTwv1kOKBzbJTijPtgAu0rJWzQRy6
         rvP9xU9iXH+vWXETfwStXXTqz20ZWjEWtEwWrxLbxK93BaCdr4e0AGzes/vTdW9g4CYL
         SdXprucELrZxUU9tfn/j99Al5ii8+q1ZMlGFYHFyGx18lPL4jlUrkyNdiTSRDf9WOWcK
         QVQ8K8Xua3rxKi5aQCAtxwdX0sLG+GM3PQNY6hawAeGksT7EI8VsUvKog+3pvl7SZQU+
         8HXQ==
X-Forwarded-Encrypted: i=1; AL+hErHkkTDtcLKK2KdU3Uadb5Q+hKDkY2lwL5RY6k01udzSyPVyo8jp1ejNHhwK+M+7Qo0mVNCnDhBEG/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJAzML0ULgnZqKUQ1gDMrd0XBSQ81oz4Ftd/pjx8CIZfPk7iEY
	eM1YIuOygXuOX1hb+EEvdLqtME8xFs66UDV5DB+GYlziVtPlJY7ad8KsKkWhT7wdPbMUqK/Uhl9
	HG4Uuk3r0aTUz7XOATGrre6jJe+y5x6yq6HtTLp/XCbLTpiQ70DfIZywf0wmaz7g=
X-Gm-Gg: AZFdTZeA2rJ7TbnoPlW3Gz898VYtOHbLgNd8Ks/9AHqS8floAil/m1OmFnj7ZHiFabT
	gqoJJiJJAP1LLfEkHteew9pO9c2Me2fDQBYBhPyBQfTzh6IwooAp9jSQpfaZvdju2gpRvOlUBZF
	nHQ13Nik+Fmmbddgq1wGg48wXTv2J0HWMM7DY3vDUsZGPPikEg5sV6ZIi6akSFhU2mgCZZZs1B5
	9g1URXu912DpLkuWm5L66nahCvTUb1n53Bg6ZeyVCKDPTu+kKgsGyff3+0RnabrVMMutQ8o1ie2
	DW5askVMiUAmPv3VL6dC6ny7l5uchdZIPD+cj3VQys2pQf9wxZ/3JRMeEx6jkIkW8miNyc36/X1
	kmN086ssEkOrUG+TBJkuBZHPw9OVbP6SKRMU0+bQK1LuVVY3qbtceKll1DWpD4tFZ+buROQwFwe
	m+bSranA==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674991cf.2.1797416560565;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674691cf.2.1797416560117;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm65043966b.56.2026.12.16.02.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:22:39 -0800 (PST)
Message-ID: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:22:35 +0100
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
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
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
        Abel Vesa <abelvesa@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 69NH-D7Bv0q5XoBH5d_16rB2juXDXJK3
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b226671 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 69NH-D7Bv0q5XoBH5d_16rB2juXDXJK3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX2jSw4Xx8oP2R
 W/lw3ZUYgPrnAnovmJgdUSM8ped303K9lcrd25/HfIkhZ9u6p6n0ZxQoBNvBsWJGPtA6hvlVoyi
 RacLrvkUvMQ17LncTbUXwvdSmPwLh44=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX6BD8CodVrer4
 EKjZFZI33cZzSbaoHx2lsIhr7dY5ynC70RQOrbqjnANDDw8Viyp7SVYs45WQy+WZIm1vAizj88U
 pmY8fZlk2kmFYOOAnFzAvVSDIWOc4ONCe7Ib0OvAP8n8nqUOgJC6WUCz7NpwUul5zgLnByjdvhu
 xftiRRrSsxmrHYs3lVU3G/Z6dpSgC5yzceOwp1F1ECrpafdQDeRs/dSyf7HR3XvrtwJOpquVMX7
 3qxkmi2N6LNls9EqviO85m/YZ+NYUovdBp4P6i+YIRGabGudxHk+wYAOO2Rv+b0EAAoqfTk5b2D
 /f9dpJ10oV6H8VOAZeZFAtRc4gNwa6tGBHsHngZDfcch61UEsmDRQ+6S7TdOSduXkFfVq8GxnEQ
 E0PA74KDmWqMHIXzWogvKBQ5kBuWME1ZHk8q+N2gQJAGY7KTZYCEon3OO1iY8zV3B7FwFVcaXpZ
 fHW/Q78kGxTILKTj+IA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/13/26 8:14 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA interrupt, clocks, interconnects, and the
> four AP BAM pipes, plus the IPA BAM DMA controller node.
> 
> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
> vendor DT does for the BAM within the IPA block.  Because bam_dma
> holds the clock prepare across runtime suspend (clk_disable is a
> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
> driver is probed; this is a power tradeoff of the two-driver split
> and does not affect IPA runtime-suspend correctness.
> 
> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
> files do; boards that use IPA enable them.
> 
> The IPA node declares a memory-region pointing at a reserved-memory
> node with an iommu-addresses property.  This reserves the IOVA range
> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
> DMA allocator: the driver maps the window directly at that IOVA, and
> without the reservation the allocator could hand out an overlapping
> IOVA and the mapping would fail.

What's the reason for this?

Overall, the patch still has the general 'midway through LLM
development' smell, please keep all of the notes and comments in
your fork


[...]

> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
> +			interconnect-names = "memory", "imem", "config";

In general, one item a line please

Konrad
