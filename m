Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826792;
	b=NqJqp0otR0xjGw23lXNoRL57A2MzHneUF5BuAe+zWksrIajeY9E4BEEvada3gNbOPnvy
	 thEdqDOuM21p5S5tSEmn46nvvOzbZHFjfRhNXcxyH6rduodx3FgGNxTNwqSJb98gsRwz/
	 3dVUcqEM2tGnrGvW+Y8ayrD1U8FvndR2MN9FPa/fZOEyyvsMVg/5RtRSOUnQoxk5HD/ZZ
	 ku/dzPf35/O39eIVUTkCy2epRFv+FoKVZ05TwhBjUqL/9loU3ILxdlvXfHWkXhslqAVuG
	 7ZwawE7icg60HoVhfB8XEOacJ3jNKTYdvVGoNyT3scQcL4Xq5DTQAeXXHuVfiK1otxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
	b=ryNvgfSERqlTOMy9xPWN3Y9XVpbBEZqKFYu+F5O4DSwNKghvSGsJf3AphiDpDkP7Zw+k
	 EpsynvLi+G6ZFajYrhlpqNSuRBlQvY8f/Sqg0srhCLNto66LaIcMx2DwYZCwvDnGEdaaX
	 Nfpf+0J/55xAe6mNmUYqVVkNHDSsrxmc0dHAXtsaQIGhoN/t+8JtmkTMTOvnYI0ScAsO0
	 FD0xxdKPD/7eoPBm3EUN2G33R/Av9MCTPvivCyGXGLRZpvZ6hz/O/vKV3EuAcHfQO/Dqh
	 6xqTS/XQa5NEnpeGX0K0IHYbz1YJ0hIX8617S4kn/4AkJJYRjpKSXe7VWno3b5RhyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iXgg/4tC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E6E606A336
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E6E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXgg/4tC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v6Zn2874379
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:19:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=; b=iXgg/4tC1oIrfiC3
	CR4SDcB9gztXJMHD8gZ++byfpiIj9fNY7s/9/9Boi/0HtAr53RrB58jifRwkaYIP
	9gCYgvkeiUUajQvsAhS1L9u1XHm9qvrhF+AS9N8gtglkIMhIN6IVJV8kJF/t0r+8
	+S+5Ukckn6eo3QSMAh9/86oCN+hLlEv0kHlktg6+fMbIwq5Bk+vsXfoimhuKjWAT
	wnBYdyh6KQrhTKDTbNjRVL6c/ySmLSEQHMs2MGgTKxl/r9R3pWS3auev68yGwh0t
	Ckr6FDGpaa9Llx8rV5tBJGzFOhdx3fBVuO0vEWRGQYZZJaXJu+6FKtBUmmONHVmS
	PGz/AA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umma4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:19:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso749675a91.1
        for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 20:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826789; x=1798431589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=FDB8Ob6bpKxfoVa94uoTmRHCph8hXXrKRKUpQjw7jt5e6E22XHaQoKMZrHH0yWI8aa
         1HXqWVgjZoBG5436SY9Q0yV39p2iDW6e8LFmSYkwTuf6TM3ZUJg/ynK943coXICtOxbh
         gYniJToDOu2DVPRFxHmm3S2BGRkvOzZz4IIECFRXYfDb+jFtDiQ9ZUtNgdO6YrqUBD4r
         WRT+Ic7TOsxzxRtZYKxuLNThKmICp2sjdtj6EkkAn+yw1t/T+he7jWSZlfKVlRBuQD+c
         np04IXmPpDuGP3uKm9FXgahcCZqLWUDG4HWswj9yHEDzp+0EH5bBBOu0NP+PVXR2Vj2F
         cdDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826789; x=1798431589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=tiEwr46WLr5paqXvkI9WTDT7hb9xabbokHrwdLwHw1Erd+cDikDlazikwpgi7OcIej
         I0g3/zN7B3S/gjAYzEnziqfTXlF47mpMPHwwflpd/ps28qrB1Pc1YJQQWGt2L57OzQRr
         tNnguT64rPVMV4Rm8m47F8eYDBqakk0hMgT+BXK6OaOLY+B8GSRHcirso4GPhkolMxKx
         Xc+UXuDvTqX2HBM7fBWnuq7F/HR0Pz0V28+yISugmvzRJxQDkL34X/cshcGc4PkMm5kP
         P/ZOBX010fT1RMXcQN7zPSoMNs0GxbpTNqdNjj+3LB36yIIZfVOnUPsnX/91qC+9Vrhz
         3vkw==
X-Forwarded-Encrypted: i=1; AL+hErGyU1aTTLMr7kQGH3E4TDSZBTsl36PO+/GZdkc/BXkyDF+a6iVivFqarolN6Kz2dO6IUpshab2U/Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzMG/IpecOVpjocUtoA1CsSbXHUY/JrpQm6vzVmxM/lsBnrkbm
	w0re7xuXQq/tvH5fwjwBYwoKHVdGCWa2YGexgwcKgruI6G5sK9ZN8m58aT+cr8GqCKmiCVkhQY7
	ikmXP1rSwQDu2MKdn3AKqNMcS3fw+ivzuHnDXgcKmMt9ElwDK+HvcLA0bD1ieiPE=
X-Gm-Gg: AZFdTZc22NfjrP6XMcWABXCBuX/HQL2c12dHjXuikul9cFIngILenKbp0IXyLWA+blP
	+e3dJ9vR63w4UjW3CGNFoFDupAIYdbSekP8J3zSTn/R6iNrIFH6/5MG2QtGMcae9SJEEC6LGeVh
	QwIHFvoUBcqctVDMhe/k8FaaMGH09w3u0+QIDHm6yZEvOEMgsNdwm+rDhYR5hthGaInBX+gJaVw
	RmAxk/bdN0EQVtLoMsj6kHE7UH6Ha1kixrZzKV66jHqu67aUDDWQ9jpyy4Chj9SYeZmDwITfmaB
	lnNSYWnUXFeyQ4+0OVy5NwW2Ov8BU2cptKWtIYKZfG2dNh9PdsuplI3n0Yi7GR72ecjpqVlhqHk
	JAqjaVD4TlUmLVwmXNywt29iMp2j1iwgB/zslW5lj99QpoJhcpjgnnrY/gmaebqSTFBwa2Q9ayk
	upfETqq/gqkbmskIg=
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875325ad.38.1797826788795;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875195ad.38.1797826788349;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Received: from [192.168.1.7] ([103.148.20.28])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212979sm34903245ad.18.2026.12.20.20.19.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Message-ID: <31b897d5-6fed-4f52-8654-dbaa49aef68c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:49:41 +0530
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
Subject: Re: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
 <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX37GiLtJatqkb
 4z8VAFTNMXKIVET3tkX7HZRVfm15dIZfSsARK40N0+e9afX6olY8sC5WeABMaNVuq53BEvra44N
 RqYowHEzmLwYj7ouIG2yRFyR8zzbvucKipN7zcp9YK7xQQfT8QJjBqeS6CEsFRSyJq58yVcQarK
 Ak3cC+Awl8+JRhAeicpxmHtgUU3QZka/RWNGNOm6QnTB2LxSLjZq/hdBkcjKIr0RrLNpNVpjZDn
 Po1VZbZlJW+uf5b3NucFKQ49cvLey2lRtwZSeK+DoJhKqq9XIoMC8AjoeeqjLwElI/8nBXTpsRY
 oMNSBe8bKDwUzxFFfgqSLPEWREkNgg6bw5lL7N173+UNyEms6+AjLWWhXJBW1DSr65ZpXxBR98T
 sPG9Re3M7CrvPWAaQAbnALGy1wgv/I6dXkilhXKfe/dZZhQ9lLMvsxX+98+jWiyjZw50X/T7DqU
 AmKWPETWmeds6iauZgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXya0OxNLyl5MK
 rKWD/QLoDqHf/Db+iNKvFlLdb+owHHRN5aUfpTtrTKJeWmjZtmhqaOLrB5O9ggmVJv5/Fn72H8n
 /ckfnonwiGUjDMy3yNDdum9ih2C2GBg=
X-Proofpoint-ORIG-GUID: ilDzS4e0wC8WI3RFQPxkMu6F_G1-683F
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28a8e5 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=HJR4uFQtxy9D55A7dzNBSA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4_LuPZwGUm5YN7tYVFoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: ilDzS4e0wC8WI3RFQPxkMu6F_G1-683F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210012

Hi Vinod, Rob,

On 09-12-2026 01:22 pm, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 10:23:03AM +0530, Vishnu Santhosh wrote:
>> Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
>> domain, preventing it from accessing BAM descriptor FIFOs allocated from
>> arbitrary host memory.
>>
>> Add an optional memory-region property to constrain DMA allocations made
>> by the BAM DMA controller to a restricted DMA pool. The pool is allocated
>> dynamically by the kernel, so it is referenced through memory-region
>> rather than described with dma-ranges. Access permissions for the remote
>> execution environment are managed separately.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Explain in the commit message why memory-region is used instead of
>>    dma-ranges (Rob)
>> - Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> Best regards,
> Krzysztof

Gentle ping on this patch. Now that Krzysztof has given his Acked-by, if there
are no further concerns, could this please be picked up?

Thanks,
Vishnu

