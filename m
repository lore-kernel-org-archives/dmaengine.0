Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917489;
	b=4ks/4JaV2DqjcLRR/M94xUb63hKLBmS8Bnj3f8t5uLKgTjNLc/+fhcB/tSbo+p3QaUJN
	 j12kdgAGb1JD/0l+bHJDn0Z/H0v+HxHXndV3j4V5X6JFkNRbIxKDkJZIahq5QF9D9oPDe
	 dR9IriTGu8rVYd4wIzeepDha+WExRUPb5uJWqWGiy0bPToSba/ra3e6CoXCYrHmxPJoAM
	 ZS+bVmP4mcoYAmEatqPCD/9myNDx8jzHRokqZy7WMeIQfEJnSlSQmZmIGx3lun62d+7S4
	 NDFxpp6M7o1ITk2erQsku++JfG+1Ph6jM/MdCzHRLeHyttDyDBjk5EoaSpKOZNay2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0neatyLJmT2WRxUntooIltmVFZ7xcgYO3tizmzO5a/U=;
	b=yWgW0vvffVlfdYHVZiVuhYY40sXZBbagSZ9dVBe17wUtubpcfBDgPwKQP+d7diHcFhY4
	 02mACLHZIwujKrdOeWcUQ7oS/v4LHNvdq71Lwnx9FM3jCHJlfEvi2hQQRPgkWOVLNoEGx
	 UjSHjin9JVwE0QR6e8/9gYXyYv0uVZxGTVRuedRnoyNuf7JnEfw3bqLxm9g2MTYWDHUmn
	 q47UduYgPQGPlcz32aYLnF8Qil1JPTdpiC7dnEnay8icSrmR8MaEymPkF/cDlSJG/HHiw
	 WL17AbS1mdm3CrXQX38uwmnf58++qOnuY0VJZ0Dtt4k7WWjdeVFQINLG2IS/sxLclXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BzKLB6h3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQWxs6yD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DA6606A687
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 05:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DA6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BzKLB6h3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQWxs6yD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V2ex2756452
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 05:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0neatyLJmT2WRxUntooIltmVFZ7xcgYO3tizmzO5a/U=; b=BzKLB6h3KCpXnjlZ
	dlJpNOvD8suV1zq+afG57OTOY27JqSxjUSU+kA4RpEjgRjNzxuV2JUy2QWd1deS2
	iwfzI9JzNHAUCjSpaOZvLlzDPuTMvTqTyYt7EvlFerTu0+ejfF+BJUiL0Wvoymn3
	wMzkohcqWZ8Tlkl4YmLfcCyWrS82Yy0XAlTr8/1iI6ePnxnz3KZaOYRM/UzxpKfy
	w83eMZhaWz1dnvLCYyrCSGAvqj5Ez7XhbPT647akMoK52dzoMSaromkN9+dNBcrp
	8aszaJojDEGLuNAOloLHdq7bbfEHT9WFzUSl7d2Ht2zMOlhuZeb209RPEbUJt1Kz
	vT0CDA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug99dn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 05:31:27 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71d93650aso6126645ad.0
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 21:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797917487; x=1798522287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0neatyLJmT2WRxUntooIltmVFZ7xcgYO3tizmzO5a/U=;
        b=eQWxs6yDF8L7OqktifdkqP6WGibUqGa4eiYvGb8ndXcGqP47KyN34e2V0lvrWqn1xF
         NB4FZEfQ+6txHf8ZR62knofOpGX+M4ACKsl27BdQJmO1bCUMYDtBpSbYLIuzhlykVqa0
         44060L3BfhsPCUOis6PExTRrmmNRLjk9RMyLIHdGbXIEEvbAqFV/T7moO3v0kuY8DO4B
         /1tZ7AJvjPdvwpwX0MZ4I+ap+MPGMMqzirMIFCutesm9gZUruF+rEe0AhBxMAkqK2ldA
         j2f1freEz/U+rnKfxr/cAIzerneCJ6EQ6dnYqEHOuE/EaVZ30dHjYtFggJOiH2DJwmyI
         bZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797917487; x=1798522287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0neatyLJmT2WRxUntooIltmVFZ7xcgYO3tizmzO5a/U=;
        b=tVk9DRUPD/fbH83+x5Bn7daAL0AyK7I/n/cIZMjJPqZJGUrKTK1Ck4pGFiY59ugBVB
         pKNG38xb4G/ly7pOzMZMpg7dAL3+2Dg1pjTXt9MUno+7+us9EeryCQRrqqhAJaygLUd+
         rxmitawuKN7qaNda7ZEIT7aZBdmUmNIhY9PSRumm/wh26dhFpfarZ2vXrEdiOwKqgMyy
         uSFncGYlRq64T8un8RTIHMkjAgTqELz/sHxMgD/y+xVPUnmP8P72UtuAuzi6q8HIsCww
         MO2M2FiZbgrXGnSbf0u8t8WRi72jw8b/hZh4IGzu/Nxp/Vw6ihz4G1Xl6BSO7DQXwDbB
         ukoA==
X-Forwarded-Encrypted: i=1; AL+hErEWx2YkZ1pit7vksddHx939MzPKcpUQRxkTA6vjTpBk+zMjdNn3jPKlAPMc5+Rz8lq+I10/8O5EIlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uECHrPTFA0GoLtP+VSgmtf7Ssh0WoifzSzypfIA1+VVpqTPJH4J
	q+VzXRQxLgRIpJFHbtF47QOMMhlTWjXi+1Oko6hI76a/rQOVDdEhJCoNaaDDCvQxQuRM86/9jiD
	GA9X1ayNbYneb4reeRYaQjDD+yj74I3x5kJLBxWqoZ2eYO0Y4KWA1M5mYKDiYLsE=
X-Gm-Gg: AZFdTZddYWEAEK0H+cd/fEFz1dOIa/Vx5jALrEhRxOoO+ZC+pCJvJy5HDP9H+LWrgCr
	SH/wCrFyqY7tSGKZrJM4Ccu1MI0fummt8JWIFlYDuOamQKFU6cCWesF/fIKn1L2OR+s67+HOqjy
	+7+xJjjRUkp7vEx7Ia5rgHMpZNWpFzERpa9VKydKNin4bmaQT6TT1vR02/T8BaMYxN/HZx1+lR5
	OFJhlmkLFbbAlytALRFIxmvvCvJ/BNTomYrflj5uohhcR2mBUUICudFdsEXcqjXeslxNh3gUcdX
	jUcezWksOHbrkU2ORfG4Akso3tH3ym2bm09jhuZ9VaMqDhuM0sLQpIhsHGJqntd3axyUoLevAtQ
	YUE0GtsBM3QxJXo7QBHmTLTbqFuk95C1ZuLN/19tx3sk5WE1ahWunTnplcKNQcDAPjN5fZvZkyC
	exdbxpIYIO0MpLH4zp
X-Received: by 2002:a17:902:f687:b0:2f7:5d3d:4398 with SMTP id d9443c01a7336-2f77237ab48mr7302105ad.19.1797917486704;
        Mon, 21 Dec 2026 21:31:26 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:5d3d:4398 with SMTP id d9443c01a7336-2f77237ab48mr7301805ad.19.1797917486146;
        Mon, 21 Dec 2026 21:31:26 -0800 (PST)
Received: from [10.218.20.244] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm59647535ad.66.2026.12.21.21.31.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 21:31:25 -0800 (PST)
Message-ID: <ae5d3758-7139-49b6-b962-149498cfebc2@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 11:01:20 +0530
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
Subject: Re: [PATCH v2 5/6] dmaengine: qcom: gpi: Add QSPI protocol support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
 <axHjkp-QKQvKCfX8@SMW015318>
 <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
 <ayAI4tXPP59fyYqi@SMW015318>
 <9e426d3a-1601-4215-a922-99f33ec5e03e@oss.qualcomm.com>
 <ayAP8I4EMyM6MmoA@SMW015318>
Content-Language: en-US
From: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
In-Reply-To: <ayAP8I4EMyM6MmoA@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7pXtJWSVdOM8BjxfaTc0ph4r39sWsoG8
X-Proofpoint-ORIG-GUID: 7pXtJWSVdOM8BjxfaTc0ph4r39sWsoG8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNSBTYWx0ZWRfX/PH92LUFl0dx
 8cAILBh2L/6ZijRGDyzj19v6fYTJ18BcDwndu/vRY8HXXlgalQmyy4z1wpiQeGRULwsJJebQTP9
 Qa+/I4cF3g7v6OKBiJe3jb6KNTqG6hw=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a0b2f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=TZjOLYJZB8DdvWLLg5gA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNSBTYWx0ZWRfXy7sWrsCraKUP
 m1Xa0959gb5qUSoHRLrVkRgg/VLOKnVx7oI0+4ZCzdaqV6+GaM4vRB5Yp7m2mpj0DNpiut3DGjn
 CUmPn9QvuC0dZ4naZLX0N/nqQ+FR8V5K2J8DvF4HVXQ6Xfyzu6+se8Pwt/aeiZY6HSvHPY4BjG6
 D3wsaZH+DgnO5loQoDNgfWBfBhD3Yn9Jc5999ZyDpvwFAYGgu0d8iKwhzJqofifJtrp5LN7N2IA
 nbTM0rWrYxIPzBN66qNWk4uSiSdD7SGSz35QclBH/LKsIkikUq/e9zwD/6tmc5sWFfULDHNNCdJ
 jXPT6x6LANtNbmwFLoPuuqV2Ay1e7gvZOgzjrstxCwNHILwmDfiz3HisH3lMT59HNGMDjW0GVxj
 KkQzxvVvxpjXwUsIXuM9ESwdXkOgmfP22r2DuJvh6EpWJ67OpJUTEsD8rgP8iYLvCKT5uu99J9w
 CARtTYDUyyV7N2RF+Zw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220015



On 12/14/2026 9:19 PM, Frank Li wrote:
> On Mon, Dec 14, 2026 at 09:11:47PM +0530, Jyothi Kumar Seerapu wrote:
>>
>>
>> On 12/14/2026 8:48 PM, Frank Li wrote:
>>> On Mon, Dec 14, 2026 at 08:39:34PM +0530, Jyothi Kumar Seerapu wrote:
>>>>
>>>>
>>>> On 12/4/2026 3:18 AM, Frank Li wrote:
>>>>> On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
>>>>>> QSPI reuses the SPI TRE format but requires protocol-specific handling
>>>>>> for GO TRE fragmentation, transfer mode selection and dummy cycles.
>>>>>>
>>>>>> Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
>>>>>> encoding 9 when programming the channel's SCRATCH_0 register. Retain
>>>>>> the DT identifier for protocol-specific driver operations and leave
>>>>>> the existing SPI, UART and I2C hardware mappings unchanged.
>>>>>>
>>>>>> Add QSPI support to the SPI TRE generation path and extend
>>>>>> gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
>>>>>> dummy cycles in CONFIG0 and select the QSPI GO format for single,
>>>>>> dual and quad SDR transfers, preserving the existing SPI encoding.
>>>>>>
>>>>>> Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
>>>>>> transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
>>>>>> commands so clients can wait for both DMA completions.
>>>>>>
>>>>>> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
>>>>>> ---
>>>>>>     drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
>>>>>>     drivers/spi/spi-geni-qcom.c      |  1 -
>>>>>>     include/linux/dma/qcom-gpi-dma.h |  6 ++++++
>>>>>>     3 files changed, 32 insertions(+), 7 deletions(-)
>>>>>>
>>>>>> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
>>>>>> index f2a2f653cc0b..59d9a393120e 100644
>>>>>> --- a/drivers/dma/qcom/gpi.c
>>>>>> +++ b/drivers/dma/qcom/gpi.c
>>>>>> @@ -36,6 +36,7 @@
>>>>>>     #define TRE_SPI_C0_CS		BIT(11)
>>>>>>     #define TRE_SPI_C0_CPHA		BIT(12)
>>>>>>     #define TRE_SPI_C0_CPOL		BIT(13)
>>>>>> +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
>>>>>>     #define TRE_SPI_C0_TX_PACK	BIT(24)
>>>>>>     #define TRE_SPI_C0_RX_PACK	BIT(25)
>>>>>>
>>>>>> @@ -48,6 +49,10 @@
>>>>>>     #define TRE_SPI_GO_CS		GENMASK(10, 8)
>>>>>>     #define TRE_SPI_GO_FRAG		BIT(26)
>>>>>>
>>>>>> +/* QSPI GO WD0 */
>>>>>> +#define TRE_QSPI_GO_FRAG	BIT(22)
>>>>>> +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
>>>>>> +
>>>>>>     /* GO WD2 */
>>>>>>     #define TRE_RX_LEN		GENMASK(23, 0)
>>>>>>
>>>>>> @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
>>>>>>     #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
>>>>>>
>>>>>>     /* Scratch registers */
>>>>>> +#define GPI_QSPI_PROTOCOL_ID		9
>>>>>>     #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
>>>>>>     #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
>>>>>>     #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
>>>>>> @@ -482,7 +488,7 @@ struct gchan {
>>>>>>     	struct virt_dma_chan vc;
>>>>>>     	u32 chid;
>>>>>>     	u32 seid;
>>>>>> -	u32 protocol;
>>>>>> +	u32 protocol; /* DT client protocol identifier */
>>>>>>     	struct gpii *gpii;
>>>>>>     	enum gpi_ch_state ch_state;
>>>>>>     	enum gpi_pm_state pm_state;
>>>>>> @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>>>     	u32 id = gpii->gpii_id;
>>>>>>     	u32 chid = chan->chid;
>>>>>>     	u32 pair_chid = !chid;
>>>>>> +	u32 protocol = chan->protocol;
>>>>>>
>>>>>>     	if (send_alloc_cmd) {
>>>>>>     		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
>>>>>> @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>>>     		}
>>>>>>     	}
>>>>>>
>>>>>> +	/* Translate the DT client identifier to the hardware protocol encoding. */
>>>>>> +	if (protocol == QCOM_GPI_QSPI)
>>>>>> +		protocol = GPI_QSPI_PROTOCOL_ID;
>>>>>> +
>>>>>>     	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
>>>>>>     		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
>>>>>>     	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
>>>>>> @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>>>     	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
>>>>>>     		      upper_32_bits(ring->phys_addr));
>>>>>>     	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
>>>>>> -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
>>>>>> +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
>>>>>>     	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
>>>>>>     	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
>>>>>>     	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
>>>>>> @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>>>>>     		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
>>>>>>     		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
>>>>>>     		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
>>>>>> +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
>>>>>>     		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
>>>>>>     		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);
>>>>>
>>>>> I can't understand why need put these control dwords in dma engine drivers.
>>>>> Suppose it should be prepare at slave side, then pass these information
>>>>> at prep_sg or other dma APIs.
>>>>>
>>>>> A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
>>>>>
>>>>> These implement is also many years ago.
>>>>>
>>>>> May use struct dma_slave_config's void *peripheral_config;
>>>>>
>>>>> Then use new API dmaengine_prep_config_sg(), which combine config and prep.
>>>>>
>>>>> Frank
>>>> Hi Frank,
>>>>
>>>> The GENI SPI driver already supplies the peripheral settings through
>>>> dma_slave_config.peripheral_config. This patch adds the QSPI dummy-cycle
>>>> setting to that existing interface.
>>>> GPI hardware consumes these settings through CONFIG0 TREs, so their
>>>> hardware-specific encoding remains in the GPI driver.
>>>> Converting to dmaengine_prep_config_sg() would also affect the existing SPI
>>>> path, rather than only QSPI.
>>>
>>> It becomes more hard to switch after add more options. Convert is not
>>> difficult as what you image. Try it.
>>>
>>> Frank
>> Hi Frank,
>> Understood. Are you expecting the conversion to dmaengine_prep_config_sg()
>> as a prerequisite patch within this QSPI series,
> 
> Yes, create a good base firstly.
> 
> Frank
> 
>> or would a separate series
>> be acceptable?
>>

Hi Frank,

In the current Qualcomm GENI driver architecture, the protocol drivers 
handle SE FIFO and SE DMA transfers, while the GPI driver handles GPI
DMA transfers, including the preparation of CONFIG, GO, and DMA TREs, 
along with other operations required for this transfer path.
Since these TREs are specific to the GPI DMA hardware, their preparation 
is handled within the GPI DMA driver.

Our intent is to keep the GPI descriptor format and encoding within the 
GPI driver. Moving the CONFIG/GO/DMA payload encoding into the SPI 
driver would introduce knowledge of that format into the peripheral driver.


Thanks and Regards,
JyothiKumar

