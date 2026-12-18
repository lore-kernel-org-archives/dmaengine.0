Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=u4Pc2tqcE3cESzCHPRTb5AWjHnVH4TNd8IUk8C1Lrsfefie5KHTcbWkoNswRKiMuqNw+
	 8Ect2ccvncxG3ZdbyXKwTWaeGfHlC7+arz6Btv50NSqOxOgf/uHrPG6ThOWWQS0tnTT/3
	 FOyrsKSDb1L95IYTfBKrOGwL2aoJP++sDSpnFOYZT6u6SoyYgeEd4cXpHlRQSSRVIBMqA
	 mbpwHh4o0g3lDNqYM2bnHvfM1h8mUmdsfbxISuxnuFcyKUs7ZvShkR/zREgNsUcH/MaL6
	 v9wbQslDMzYMtCQ3Bjsa4GUGichK8+0Wxlh7ls1cgKeSAosdJ/gMUP7gRmS/cRVTcFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=TLAejzjWVv0WabVhxH+bI54HBlvu+WgJLu2EB1AIXDREFvgMhmNJ6MfBd2pdUnKrjL47
	 604dXYuxPPNyrlOblA+wfnO1YjYcS1RZwKEYjvtOh7mrzxV30nhmui8I/mCWv2Yfle2fV
	 SdYz6pU1N7dr8uWUYInHUuUxd7SwTlwxrNlqcJR48a9grsw+ExOlxLwRPL2W6pZpN4/xy
	 J698wyVSe8iiICpQEMF9+GxDdNbW3fDbO/st3urxWRQ9pL6wrzjKOzZ1JTE9PUL50aNhc
	 wGGM9VqlcfLyZcNX6aMjm3ZpkGwUABJXBWdGAafvijZEvKct8F4PPynxrmZNgfEY2cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723D1606A334
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtqAb3018436
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a3u2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602089eec.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=jgtLK+iK43N8EPZrlgHb8+4ZjlCVXnkDg6IfZCOhnKlI9RypaYY4QvQZD0qIUq1MVc
         GB+Rz21RdNr05dzWhtCqclofeavWhHSi19rHN02suB3GFJYexAOUG4yd16Yg1GFoRoJN
         xazzH+r+2PhIh/O4Kj6Evrnu/jlaXLW1BSb7D8A7tqWtVlnlwYCKr5aer2H4SpWiG8KT
         8ybxVV8flrObnTuwe13SmGfC4Qy0a1c8FC/vRtQ+QGenSaCbVidnXYW/qd0lyCwG3MnO
         YXunnTszpMcJmLvznnSEFQ5DbCQC+ZrX4J2Zp/6syhzEVc4ZRnlFFrWR/Pcto3Te1IvC
         +81Q==
X-Forwarded-Encrypted: i=1; AL+hErGBbB9PIrteRQsrdpC+UHNFUB0aXz99UnIanN9iiR6VWwkBFuVm9Knk4lOT1zjkeVKItK34JsYBTgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWXvFzYSYH97q3jOTTsz/H36X7HjdDaFV9ceQW/J/n8bx7j/lf
	S6RtF1fqF8Ii/LTHRVA+E3WVMRTR5w9+KIHnMCX+nWWZE1SwMoVpUDBbZZ6Lbm+Db+AfeS2yaRA
	yR2+SLUOJ5JBv8Cd/tFou5e740A3XMTvJxZXUqBuUU6F43ST1K1IjEdYusiBa60s=
X-Gm-Gg: AZFdTZcl8Jub+ywa8nZ7KmTAmZol2m4W+uAwPkz81ClcVXrwSQ8TSi5YQ2DJmBC0+k1
	NR0I/1cSdYY4ZnpII2AeEp7g+QWUwot+js6k/s4SIZziEyPfbPIwB8kuy9HkflfETWoPYQwXXJE
	a1cR+pnyGxSnUAvP1UblejxTeaJMMSmuta23wggbHfBJgCs82mphMLUzX/Tb5r/pYXgnQALr0nS
	+fUdBZ0b8HnK9FBJiX9/dukV2JATccM28Jk90mya/oZrYWBqcG+dPmc00KABNX7eWdGle67ujyh
	EsiY1uYAJiu1LMlyVybhL0PXUtEJiZ3wvqymjoUJs2ToWAKimr1pIeqTw3IeH4jjow/6AHjyGmZ
	d11Qb25tiu13PDyiOMadul/csh3PKqW+0BFRwvWuJaaDoUj9DnLFqRZLgXpB55+41/HH9s5lUWI
	g/kdlDEGkECXy9FEO3ISYMTJfPhQZ6D2L4Bw==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010655eec.28.1797616175937;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX5vSBjtSyFFte
 emRSMNyFuk7J+EgIgGCGlEQtJdJVFpOQekGbtArC4ytkBz9U8tk7iB4rhMZKw8JIDlNo2QGRMIr
 R7luZ8ggyPsfPjkPV9FTnIfHKHiWeAc+ICRUM3Ip9duCMsArpaYTT5+dFljI0pi1YpC4osNOLOE
 yxvZpvsbR9WnVp/oHUEgSlaM0eheno8naax9iO7ZtUnp/Joa41LVz63gmXrTxT4JsT7RkuO1bas
 h0JNhR0SJVlHMrb4atKBBNHblCtCCigkKKR7T+QoIci1f26fLbe+OslxaC1S8T6vIllBGNfQ2ch
 efwIB6OnJYgy7viqqvYIKPIM0Y2lWxCF1+6gW7XJ0vhqu9OcGGGgHPNEVameUXosP5oVRLRyAGn
 rPDoaEvjnB434UDzBOny64R+Ijch58GsZbiPsFTv36vgwfh3IDB4LcN9ZG+WoXE5xRS2zfmH6ll
 tgfSC/OGhLXQWr45LHQ==
X-Proofpoint-ORIG-GUID: 0sPtdtqZ4rZ0mZLPVRxuX8UMuni9KzPb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX3b4XRXSoJGTq
 rkRD4rzhtIJmoqSSrS2KSuWkJqvVL+befQTIAUqZVQCSj+oJChFGqNpS4neJK2eMUXjZ44Hgi2Y
 znt6eomXkjxgzcGsylCCex2CoZmgYFg=
X-Proofpoint-GUID: 0sPtdtqZ4rZ0mZLPVRxuX8UMuni9KzPb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


