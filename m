Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632896;
	b=qb3S0SZgP8YAxG7IiHhtyF9M07rA/4mEcl6uP7Y0Ri2gND6C62sz60sKLykfVlR1Whaz
	 vK9Hu87t+rAO8Qxmqds85rXoOvw57//gpCUaY5f6NI/bMNiMdEPv264+4Qb3mNU+wENsl
	 uFOQru10pOiZ2r41Rdc5TYO+S43Jj1a/n51vZ3HEbviFUdWFkgngUfW3G/vLDGLNhkwYl
	 NZ2Aaw8jl4To2/shvSFVXwSuMt5W4+cf+TUnRpl9B75zstt09grR7JthWDVE0Pk1yzmya
	 mXL+GngcIHCmFmXqvJGNt3GqYebnEDmt11ZD5f3nl7YaDC0lFD5baoa+OD9AoFjlAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
	b=ZXew+SwlyAXzxAbOfzmuxpmqKx7g6ZaOuag/NDHCDzpOBza/Ts9htOSM2Hz1br61ZE3Z
	 9d7w9lVZNubUka53DBpD8JocrfyP3J6VI03EC+u+t083MdEO57qbTzb/carCSGs823jSl
	 Qs/+coSK/bx2ZwQd+KlIi26xHS08wAr1agE9uq8iEojFn8HrHyOXFKu3BSH6e7AJLX25B
	 t/RLugTT5ILOJvYPJq44Urg+Z6gD0Ryu83OQrGcwysowVcfpQNx/ruja7x3LGqMHpyOYc
	 40NPmZzQKLsT5BdJU2Pbuh0BxY3rm7igKrHGTqWpObeEw/0qLVx37pfJpqZYyCwTjuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RumYYlfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WeFZ5jOD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992D8606A332
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992D8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RumYYlfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WeFZ5jOD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0rk904277
	for <dmaengine@vger.kernel.org>; Mon, 7 Dec 2026 08:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=; b=RumYYlfg97NIJc10
	dkCgUm+Eg+WCUT0DpAgBqKpSeX8a9oof3HFBLnzjCjw/pkN8D3VBXdlYK3HRI6LY
	YJ9222DOm8JEY52CgZuMp2Fhfl04OH7aqLjDAiXFJ5FdUThswHWoM0cRqi4fxi7m
	rRSCg4C7X6sY0FByLlpSXYWqlKOnrNKC09MumV4TN/FhVJpelN8bWVG/eM1w5+2u
	8Sgtvcwp0EJfW0ug3WZQmpcYBpDdRWGOIEWcGFhQyunSIoxicK3tddiUmT4l6vOu
	LSOYJ2zQSr0VZFG1RvVeQm1LMoLlHJpKYVe0GTxBDg9xuTwdDyqhDwGUmBg6xp66
	onjaxg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxku6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 08:41:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so41039775ad.0
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 00:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632893; x=1797237693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
        b=WeFZ5jODzEQz6K/ESIF4N0+xFTh7DV0RAYTgxqxSWVSKAXthuI4rrMyWwMc9RoiCcG
         sNEqu8qtnQFhx8b8vorywi4cu+88Wy6bjAx8cFAzDabIvzBGltQOnmzYwUAIRDbeug73
         kwgTBiMG9Ste7jFjg+cfXaFMvu021oD0Q1Lrw4ANqbTVQAPNoLIyQ771I0urOxj3sK/O
         lcMd04u58HukBpYWM0b4n6W3DuRWBybv4NDJ9e3wesUz02M4NfJwWwcY+Ng2n4AhYJSb
         V2g8zwodCgKazQxS2Pzyzdop2Q8O6tiWEnmPQWPrgrZbh4RTLMVeaFMD3O8AxV5ktCqG
         LQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632893; x=1797237693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
        b=uaFZYMU5nuBQjGEFFd8H8TfXpJEcIuDCyItTqPpI6BOZ5HRI7clR50W/Ygwm93TTs/
         JEPxgQJc/6baR40+cXPu0zDbTLHR62ka6fLTlLXXsT+EtfbMOrR06xW8lrqCwswfe96s
         qZhKOZHTPjFNaTrMiISMqqtCgZQXhH+vcTq5s7f5fk0V9q90EKHkDHGkEAxgRU0/LMpH
         E/a9BMWHUiyHs9WZ0pHQUCZ80EZKIBgDMG//bcSMOm9KZxr9pVQJIbYGtnkJ+U7EJfBj
         ZRlyBLhSOJZuSgD9Kw34AkU7ra4lrwU/ykBXJBu16g6FkTTSdO5pF3A0O4Giy92Eezdu
         gFDA==
X-Forwarded-Encrypted: i=1; AL+hErEuMxDh+EZk/YWCHVyK2Yw2DOyJqKl6fU6jYv4edU2LFQqCOH9erb35msxhUpJ+46VLGBykb+zXJhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHszUHqX2wFIKRsZ66rFrAsB2ELdkY2zV/tHOuDdUbssGDQ0MOv
	MR66XpcqIarqZ1byYLabYL39PFgyeUaxQtKME26Kb/RobgCaAV6m98KeuIWlf5EGx6Lr++AMFXb
	WXI1b5E35m5D2z2O0Wzndb1DrsaJM+ogEWAFTXV6AFunVDaSGdp//nL4utSGgTqE=
X-Gm-Gg: AZFdTZewsJ3omXfGVfJObdqtrcqadfAtvatUfceodlhJdKnnf7PMyHYLymQy8f2W/UE
	13QNRJXxtDiuK2H07K9QIrFhKP3wk1IPb5Iu/1b8FZe2vcY3Moom50rNLoqnI80Sky2geCP3MAq
	EpRWHtGe9i6FScX4omdAf7BVLORFqBqUdBevMoWNtNbQ0sET15qAqRhs1VehGPtEcg+hZlKwVMX
	5KjKCyuuvIP+txZTWzGwpIwRento05+PVq6ivJFESwREeLT5/Th7lR8lfI//ue8TXdYkED9u/K8
	Y9YMapatYveBHah9Wv/sJo/qHmgFC2vfNNQutQ4J4xKijnn9N6qadUpo68svFiGJaDYrJNWLDkp
	+o6TkCp7J3AER+uS3nAiTcR+2CbdXGTy356AxSoldiVRbm/zNf2zBQkso3/b8L/ZHoSuzVateDu
	G4xgzw
X-Received: by 2002:a17:90b:394c:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b5e06629a1mr9163178a91.30.1796632893174;
        Mon, 07 Dec 2026 00:41:33 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b5e06629a1mr9163145a91.30.1796632892676;
        Mon, 07 Dec 2026 00:41:32 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm15763858a91.3.2026.12.07.00.41.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:41:32 -0800 (PST)
Message-ID: <535866a8-b5a6-4f89-ae68-125ed49e707c@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:11:26 +0530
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
Subject: Re: [PATCH net-next 2/3] net: wwan: qcom_bam_dmux: use DMA transfer
 size for RX packets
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
 <20261203-qcom-bam-dmux-qmap-v1-2-abc2e80a03af@oss.qualcomm.com>
 <axKSgIkcbRwliRni@linaro.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axKSgIkcbRwliRni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8SM9A9RQ_YFB8BMvFH8dLYm9jBsE5Y7W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX/Tg1O2I6Hy9U
 9BgcibEJVsgJqfgZ6KjbqW54/x7hrZZaqZr+oldpemsOdUz7DNhaN7a0rWWLJrrsF02DJCxkstJ
 nye05nc+DP6lOFuxtxU2D5d/ybWmqwkQb3v5tWJQWw+GniX9I2sQMeyn41NlfluTN5QyD0KJfX/
 7qz+fJZjN3PX8oFPUk1K6zjMO/fjq8hL5gEo41bMBEpQ1AxSKbUAVjr2XAhzu1Y4M+bha8Z6Oao
 Px1m5SPt2L905DSAJXCQJ7L2td8uxlIK+7gTpve8bVzyUWKzlVDPs4LGQLNdeiHiuD0OFCQ12+0
 ue65aEfe8myKqwjkHkBWbPLjsCrG5M2Up7SQVap9kkha/TdZv5ULOp8EimGXXtF8oWf7QurQ4lE
 FNF9cIHjCE5ilnQbcnHO/yPaaDiPwnsiblEE+AifLaMnr4/h1vVC/zT1cambPpU02c9skRX5Mk/
 sEGSFbsV14CaFEwa/NQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16713e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=OI7HdsJukkwcRUpTfaoA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 8SM9A9RQ_YFB8BMvFH8dLYm9jBsE5Y7W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX1+8DA34YWmoP
 2rcKuGuOhOkZF5pQoKKP/aeUHkyGJwzJDZ7V5OfKUXWjkVN6c6bwhU//9GnYUj/AKoiBo/Vtv4Z
 jZdwTgx/EsAJcsg/b5+86me4pV7suXU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070024


On 04-12-2026 03:44 pm, Stephan Gerhold wrote:
> On Thu, Dec 03, 2026 at 09:40:53PM +0530, Vishnu Santhosh wrote:
>> With QMAP, the multiplexing protocol handled by the rmnet driver, the
>> modem sets the length in the header of DATA packets to 0xffff. This
>> means that the payload fills the rest of the DMA transfer, which can
>> hold several QMAP packets. The driver treats 0xffff as a real length
>> and drops every such packet:
>>
>>    Data larger than buffer? (65535 > 2040)
>>
>> Get the number of received bytes from the DMA result, and:
>>
>>   - drop the buffer if the transfer failed or is shorter than a header
>>   - take the payload length from the received size if the header says
>>     0xffff
>>   - drop packets that claim more data than was received, replacing the
>>     check against the buffer size, since a transfer cannot be larger
>>     than the buffer
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/net/wwan/qcom_bam_dmux.c | 38 ++++++++++++++++++++++++++++++--------
>>   1 file changed, 30 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index e1cc3038a724ee2a3eba4a9d97715f1f5966452d..a7d05b1b8b1230d1d54e9a7abcbc16a16681797e 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>> [...]
>> @@ -593,9 +611,13 @@ static void bam_dmux_rx_callback(void *data)
>>   		goto out;
>>   	}
>>   
>> +	/* The remote side may leave it to us to use the DMA transfer size */
>> +	if (hdr->cmd == BAM_DMUX_CMD_DATA && hdr->len == BAM_DMUX_LEN_FROM_DMA)
>> +		hdr->len = rx_len - sizeof(*hdr);
>> +
>>   	switch (hdr->cmd) {
>>   	case BAM_DMUX_CMD_DATA:
>> -		bam_dmux_cmd_data(skb_dma);
>> +		bam_dmux_cmd_data(skb_dma, rx_len);
>>   		break;
> We already check for if (hdr->cmd == BAM_DMUX_CMD_DATA ...) in the
> switch statement here, so I think the code would be easier to read if
> you move the if statement above directly into bam_dmux_cmd_data().
>
> I'm also not sure if we need to modify the hdr->len at all, since this
> is kind of a header/struct owned" by BAM-DMUX and not us.
> bam_dmux_cmd_data() could just read it into a variable and override it
> with your calculation from the BAM if it's BAM_DMUX_LEN_FROM_DMA.
>
> Thanks,
> Stephan

Agreed, moving this into bam_dmux_cmd_data() with a local length variable
is cleaner. I will update this in v2.

Thanks,
Vishnu

