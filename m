Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956067;
	b=bFBOZw7bfVzt7qn/rabBzQAsQdGJCohOEWYoFktymWGnmZaSAzTzHejOylMGD/tGd8cK
	 dIp/SHrVKyhpEq5yyRPSSovVbQYSSwj0AqLzG0VjUpr8Thb3fQT0drejs7uoeCAC9BBSo
	 5DT02J/4QGHvsCssAXOT7E6TYx2z+fZXxpNC12KHT21iM4XD57ib9xhO/cpFTmaid7B4m
	 h6wPEsO6juOdb1dQdYLZKGNpauTXdv+KdtW7nlNEgFMA3UIAqYY/6ZbB8CB9uIxWQm8Vx
	 qQjf6cqwGk6z8++7vifPG8kbHEy1z44DPyyITbEOsGfgUbL1qnbGqj1dQpMxXHSplHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=;
	b=vaXPQh9O7Q6w8AC8kKIKQc6CTFOjwjs2TPHNDZSa6qKwsaQfCkaHJgDspZnWBbftkeIz
	 yZM4m1u8n25pG7r9UjX62fFlILBF24GbYf4EeDS4tdt4Zsc5DRDsnSXgKX5ipdAYjcxpC
	 KymWxH4MZ6sRAlYENSgu+Y1bjLIfnHq+obDOoGepB5wiX6pNKJ1v5CauSuZ/1Wj7MvSql
	 eaj50+ubM/cvjzDXet+lbO/S7c/ZtDMxQX8f4DOPi3c43Vz2jOegynXvPP9DAWzyoQWfR
	 Apdy8utyngVX/sY+HulJXHj6cqTfxUEB1YFxnrrgMS61eVnpVxZekyUSqvUZ/n8jfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6TigiL8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/nv66B+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213EE606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6TigiL8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/nv66B+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALLdB3020541
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=; b=Y6TigiL8p+mvoJWV
	SynOfV0qMsrzsetGt6y20LasarNzNvMBuu5MMKgEQKSzmYxVZ16sd+kPgKQHlLFk
	z27Qp8lsQzEuoLM45NJrM0bAz1xuXfUQSjUdVOH4tdH+aXvnkRKyg4UL1hc//jYg
	IgfcZfRGTa3TlIh7LOJpS3NZcHxLDFKXP0S050x7e+oUkFWLiz2knyKs7gHpWO0i
	dcrZIiUbf2WFwvdDVp+me6Nk1oiTiIT/f2v2VPMfMzY5JLv27qNnbeYc3xxTjKbs
	m7laTZk0u9/g63jdu7IGxIJ3IfHoDhcgCEHBI5hX1cY3jDvHzTmhlr/XPzEpJzkC
	+wyieA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqejuxn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:06 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67935d0ddcdso4743462d50.3
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956065; x=1796560865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=;
        b=T/nv66B+Rr50iP//sEWjxguxfwJama7oj6FSowVrurHq5c0Rez+eLZREvGTU+boZVi
         swIw2192V3ghHRtnPYVi0FoeZDWWKVRdzg7EggVVp0nVTdijLrxMspACAbdNasHHaLTz
         WtJIbA2T84waQuXM1WHv1KvkQEWFFHolpMD7kNJdLo4lpY7tPulzECewGt+jB34acAeG
         a05q76hFRz2WqRlWCPQvdVbHw/vi5UF8rIb3qlqr8pcA4zG/dz21zt8bdCoolm86Z7GN
         5BYX4OJqhAUuSGFLZI6lV4fzPyUqD5A9eanAGImNf8FLpypakU0RsGYWPZGYQx5FjeUM
         IYFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956065; x=1796560865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zve6A4OpqHf1dya/G8tTgiem2bKiPwJzhkBQ9E5mC0M=;
        b=Ymh51UXnsfzzgoUEWd4WY117TuUemx6ODr+LCH108sDbWeqB60/kWBFWU/XW1UR2XT
         gp8D9f7Pp6LKdJ6fQA6arHq6OYH+UiZWNvaUO6RmzIna4iO6jv+i6y+okYAoQxY304Ez
         pgxqfoTedSXTSwCGwjkagjyuxeV7qvi3uxwQvvzF7H9JeDLo/PC8r5BLeNynMRCKdNFL
         ry9PRqCZMKJGY+96VVCif/k4qKVXy5zXK+rGsfzN25OrihGARzNrNuOqbeHMsZTzeStR
         z782z5UQYigckPZCvvkL1YghXooZDZhXU+S7Wk/P7vIym8HX5yOJt4xFb6sj083maL1B
         4t5g==
X-Forwarded-Encrypted: i=1; AL+hErGfDUBsx4vO3Sy6P7VDbaVMqYRGX1rLSuIoBStH5+pN/4GqEwa+6t90FAYRJHMlOUkYEGO+fT78ZME=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kt3ZSRMDUPEXCUtcoeH10nGiY7MrBhpJssGDr1em80PEh9MHG
	2nS5DdQop02UTXvBiKZi6WjFTflZMASE0re/2uujyAeYBcfOi1etkph4pUJx+T9TpV7IhwR9aPf
	YiBRvfWvEgraWosOyDJLpI9hBjNjTapcclh7S6PdDjAY58q46Evvn+3Z2efFZikA=
X-Gm-Gg: AZFdTZfg0d+Ug5H75xERNeYusTtQfrk4M7Ys4kLGXA/ELV7Aa54lPc79NKgnw3mbqBN
	lN2kZVfSdnPRZ0eDM+NfyLxSoTPn7qhoXK/PbuiXo7ljCHBCazYa6lATUC5+mg9P4EpZqjvyl7C
	oOOPBI2O8+2C1ZAkfJWnXhuAsoN4yntkkEEE8ZritNv/GSKsA0fhlNf7I5PjWHfPdmW3aAORlfE
	CZKwRZjORQ2lP3K0EZrfXNV73mqdiPWSmJtC6DLPxz42XVaQITJ2Decv7tfK9uBP0bn9S1Om64a
	YbalPUgMpIC++/IpdGTFkpjgwSxGQmtdF7pmCNkRyAbtCM5/WjCufPmYTxf0drAHH3JQjN2DXiM
	nUdAjInqRJ9AIMu8DvNBjCsiQ3voruWb34jMy+LdHR1Rxbv4CoOJGDn2t17TBMJEPZq26PwQ4nt
	S+bxhh5YkKWg==
X-Received: by 2002:a05:690e:140e:b0:67d:ba3f:a9a8 with SMTP id 956f58d0204a3-67df43cb8f1mr13810649d50.17.1795956065225;
        Sun, 29 Nov 2026 04:41:05 -0800 (PST)
X-Received: by 2002:a05:690e:140e:b0:67d:ba3f:a9a8 with SMTP id 956f58d0204a3-67df43cb8f1mr13810632d50.17.1795956064488;
        Sun, 29 Nov 2026 04:41:04 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13942225d50.18.2026.11.29.04.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:04 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:21 -0500
Subject: [PATCH 4/8] riscv: defconfig: drop the MMP_PDMA entry
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-riscv-defconfig-cleanup-v1-4-a1499084d8bc@oss.qualcomm.com>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
        linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=853;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=aZbxDvtCD7TLrS9ouEc68uzsG8KDEqOCWLMDRV7SygI=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWTs/6VsWksfluSN/zjRYsrF00+xVt6f5XPHQeh5z2
 /31522KHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRhWsZ/tll2R7QSNZpeyhq
 ZzGdX/opj8Vi/69G5wOXrWU6x5H2nJ+R4SeX7wqpX7c0nEN3+pbZMEXNiysyvPHLve3KRdkzf63
 9GAE=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-GUID: fgXhVwOBih0YW4m9pH6bbwvVMBZvorbU
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0c1d62 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=qawqzbUFI4B1tMmlDb0A:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: fgXhVwOBih0YW4m9pH6bbwvVMBZvorbU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX7MccEarPo8f6
 SR4csVFV+/ErrU1H6gUP+mqDJnIbnO1+k5PS0HYdCb5YYWRonLGH7umP4gLvNLBIM1/aBXjW3Ni
 wRD5B49SXcnfFsqadPJT5oC3cm6oY1XJt8xbUjqdeGqvKxmrc1tKQjAN6kt/UB1pcVIo1mDB5Sx
 fF8AcTFUe8WhElliiNPkZ9PivoVHzpT2zamFsW0qApPHbUYo6repnnJ9cg8GxUkkjC/jfylWst0
 4Q4Yz4o+nxVNzLx79qpB5RV1IWz59F9dXfl7QUiIkrZW3wMACOIO1Awew1LwSxskDiVKOTFh2et
 SZNMs6IrrSizP7L0oxYL0uOrV0kZdJqYcAsPGNHNSlRcZQ5B2dFb0IyjMFcPhyywU5N3T94PaE6
 0bJaA4gK4fuJpSEcg45phBvjKZCcxZySICumF6fZgoziuh3OVA45Pj7PTfDvRvJIEaTIdRyExF1
 YQw8yLfktlE1Jxonmhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX+js161qWX5j6
 Mg7EbBHmTXMc9D3UZCRalbljQ971G7q/RUMQL70hWSxhRdsN+5x/97lWBXVdmIb7qy3v2iFJTFw
 D/M4j6q3PG54mr12TPAxpyLR0U9c89U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050

MMP_PDMA is currently enabled through an imply in SPI_SPACEMIT_K1,
which defaults to m with ARCH_SPACEMIT. It stays enabled without an
entry of its own.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
For information: the dmaengine patch of this series gives MMP_PDMA a
default of its own for ARCH_SPACEMIT.
---
 arch/riscv/configs/defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index f2cf025653978..d6ca6956ce918 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -244,7 +244,6 @@ CONFIG_RTC_DRV_SUN6I=y
 CONFIG_DMADEVICES=y
 CONFIG_DMA_SUN6I=m
 CONFIG_DW_AXI_DMAC=y
-CONFIG_MMP_PDMA=m
 CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y

-- 
2.43.0

