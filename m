Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956049;
	b=ZyT4I7bAr7CEEl0FP9eHTvM3crz0wRSW0yRHL7v/HQQFp3Au5BSg2+td5QdNhnBmVc61
	 ggKMJoq3xngdVyQBzuzeJWoX7LTVlceyJQjlzcZFSedQrSwUKuWHVx2XfKgFNcN+eBe35
	 afaKIofc4g+aixdY2hA4HUsQFPHbQZefAIfSA/vFyuwfiH0UtIEpRapsAVRL/GUsm8Lf0
	 cBRPfnAjVxlplgB28zU/NE/TYlCPDCXEZteSaggcpOzFVqvCkEEMJrnd/rUpPeHwYbTbK
	 FGbj0dRXsqQ2RCkE/fJ6RPnKmAr/gKFmjTpD6xRZLek1q3n8d7+nBV83B+FjkkMiSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IeNc+r8aui6H5krsyliKMEELCEdT17nJUzrWQOHrcM8=;
	b=gjIZtGMdf5ACwGwLhvDIgQpMkkUSiDVJQc7/Tw87il95ofrXrvaVYpiFdVItjobwJZ82
	 OdYCNjWInqN5eLTlF13ojQ+n+hzkdBDwur1hZLnzAl0cz5ZMUiTS/rrZ6A8iAxcdmNa16
	 TtOlAiGhwge6LUikEp+5ggro/PgVlgBo5QrzWQaN2hviCJy+2B0DGtBmuCouK/K96SZxc
	 WbGGFqymeGP36a04fTPIkAa71/uZHX4yUFInBLZnOZ9pms8qfTEOmzn949ZQwFU9gBzhw
	 94ucxdoaX+HgiRmKL2RoQVxQ1bfkMz6HVxAqSRsRYgDB/2lQYYau3u2GtHGHtaTP9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbH6AvY5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IznOwY+G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E32606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E32606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbH6AvY5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IznOwY+G
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAME60126306
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeNc+r8aui6H5krsyliKMEELCEdT17nJUzrWQOHrcM8=; b=SbH6AvY54EozG32E
	q8+kD+hU6RC6URuKkbvDCPrm6MFF9eLLofb15rbopUuP0tXYI8cpi1Bef3EYRhNM
	MAcMXo/f1yqLBSIKZuAqrD2Z+VRZ9VPrVqQzdzecu1kbo+psT2/a39UQkdfahJEY
	fBu3xK6szp+Bwyp260Ew36oh/cTjd9Qi7D83LfpBqqGorHEe75LqBmG3Nsges2nV
	pV2osqu0ZOmRhvC45i68vcvVKCAj92ap+JOIlqHbGQg1J7R7AMjBLUL4iQCBk2OF
	WNYZbOUDSZ9AwscsjkelQrSnG0p+o+FkrAurhVxZGwp4/1+8qEAJFkRuXaO60wx3
	FrFRHg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7ny6b1mu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:47 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4d9d2e261so140388967b3.0
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956047; x=1796560847; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeNc+r8aui6H5krsyliKMEELCEdT17nJUzrWQOHrcM8=;
        b=IznOwY+GcTQ5g4qphPTvAuVfUvqbQMkYeKWJ9ktti/5ANPF/QPRMw5SEe4+AHniTUq
         g9dUN+x5L2waF03AjFEIbjk9CJdNnAZt3uVgiCHwPad3c24zPwIS97VybNVikJZYARFB
         2RZBEjwLgq48YxWSjF6k7YRKfj7pkJhmSC4eh6IQxSu8Y6o0GWfSzBxGyrS9rmyCd3bV
         4TFUDiOvaK6cTzz6cDpfoSJz2TirbxHh7SHXfneXT4zqWJGKmFRWJZlc9KTz02gtcTMH
         WGeY8yRPxQkySrUbR58OEj5IJI8lq9mdoyvqfMHPBglAPK97JkZTxOOPhg1FLkDdNMVO
         zsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956047; x=1796560847;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeNc+r8aui6H5krsyliKMEELCEdT17nJUzrWQOHrcM8=;
        b=h6aU+8h8Pez5Rx8Ff1VXYjE2HYGBSfAF1WBNY8RseAjCubRXxNRLHfzGBGOJPNEnyD
         5dsRkEePfHudY7NzQz6Zhk/ONNc1jmGh51qGq0FSBMLlHpnxTBhNuk+2pGQl/tI81IAq
         DkSUSMqXCw0UpvywjNDIc/R8wmpndC9zuf2SwauwBOc/emwc0+unTuLnWp+UQPmP7347
         WRCAUZQ5uaT0tFg7QlYgx34Gd7HNdaZA/EfFjE6c7tDYa7tBnSR0mBxlkRY2b/KIzjUA
         1YWErbEcqpXSPSSJEiyXFo6a6+6IqGNWCfI5SUL91awFAb0yjh9HuuUAV/hhz4Kzhe3X
         NZqg==
X-Forwarded-Encrypted: i=1; AL+hErHxdydKz4tanlGfRET2YaBnZe0xR3JjaNFFbFICcdbmkPVWuoIiLKibkoiSNtY045zFzscpuyWijIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xHD6hMIH7hwz2zilyZOlAa8IKqZpvSlHeSpGeWhm2w8zDLyBg
	LUnlZ1sTtU2NSXNn7IAnXz0y8ZhunTqLOmk/EWyw6L6xc0O7wz/7NXdVceE/dNflta64HddXgKg
	WvO6pgcJaz7OA6sAEt8yKlblEaVwGvrFRVVbrLip/cfzRnKI9ZssxVuYNG8Cy7F8=
X-Gm-Gg: AZFdTZd+1nC4qNVMttAlw/CzToh1aqDMr2HBsWy3OMnvtzbv5Na/9LdUSQRqV34vVcV
	iv4EtPsoerSXo/VO7KXEdaYkGsms3PlNOvOX25QA79SKmpzWARMaHgCNHsbaFSRne9s2tQIIzDu
	+NMoX+CuxsN9+9mYHW/Hh8x4xiCYqIINtn9w0hO62i1qDdw7/LGlO7HByb3EXGylqeiO+Z+P8s8
	0Jny7CjFxv729S9OgDzYPdLLINdAD/vhxLUEP7RfEcMoH5Sddo1C6uQPj1UnYa/f1+qMtCItB7P
	no7YIfUpORSl5zqbA0y0KzVlNOtG4YB559jZ+zCuJVtAg4GymA1hgHi3QCIoZqfALJdXqJgg26u
	BsJdlkcHfFhy7CQlBEEr9Oeyvb3o1fv6QgsQVOK9Iy2i3EAwLdjlbtD2RKscMHe+5pHzngCrMzE
	y1a3Zjv8IA3Q==
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id 00721157ae682-8b5942b15cemr30410347b3.58.1795956047328;
        Sun, 29 Nov 2026 04:40:47 -0800 (PST)
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id 00721157ae682-8b5942b15cemr30410207b3.58.1795956046680;
        Sun, 29 Nov 2026 04:40:46 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb0a2sm114127717b3.27.2026.11.29.04.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:46 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:18 -0500
Subject: [PATCH 1/8] riscv: defconfig: drop unused legacy netfilter options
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-1-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2378;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=8zwsl1ZCRZHRrYuVqW2cLvKnIhUxpsAlNuUnl0esc4w=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWVtj9vfVRQGpV6xEdt5N8GTVyM1bON86/PuSB3dTV
 m3jvH2xo5SFQYyLQVZMkeXw0Zbsra98on2fc/6AmcPKBDKEgYtTACaS+Y6R4ULf3TP1y701GO/u
 kr9T9GvD97QPMhfuJwmGZU9TnrnZNo7hf1rEUenLv75EXujQ3XApo+XF5Z776rds/jktEvv3MrT
 NhA0A
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXzU/msPSYM7Cd
 htJ92dY+6kvRBEnzfBM4ZAxU++VbJfWnrIVTvHpl9JVWH1lYy95jzsXLNoHwihlezPGXGB6xghE
 ZaFjgKR8tWlVrGijBgpHzsV+CT9vlT4=
X-Proofpoint-ORIG-GUID: PcqKkf7V_Pt5NLaeVz9NFywkAri_ENU3
X-Authority-Analysis: v=2.4 cv=TMfQ2Fla c=1 sm=1 tr=0 ts=6b0c1d4f cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hlIhYTXZGPzYgrTIzlcA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX12S0ESqzox33
 qF8H/owYW+++whCD56Rh++PyPfq1r3Jwq2NDAoBYTtf7FAzLTtTXLfXs856ojKGNMtI833fcoS1
 PxYBvk1a20wHQ3iCTFlZXP5XxXxQIGkzEzQ1MH/Cf+qzEjgk325ASENgqQkeJTE1KbpY7kYn09G
 NrgTsz+v4NrZ3dqT+JVyLEtizNoL+E7NEHG0wSA4eVFMSdJ4AXonXBrj92xb8kO0Y00nIAIiGwg
 zXTHYmpGAdk5ikAGQXBs01k9xQ/JeE93jtAxlgm9bvWIQbLxWAjfEcFZczxDoDu2+Jn4Cl6bS6c
 mBHsL+KCe3+ZPy4/xxgyEHbaVdr8jPLrOvsgxw4PwmrMl+QH/zyOL6X95Kyt7qbnGfCuGlGQ9PA
 VZr0Mm/QavDUQ24iIf76reaMr2MSptA4dDmb67phRXz/bX0pJWvVBbF0jgqnVWxolxJSTR7wM7L
 BEgX4VzhSR/bcLjBUBw==
X-Proofpoint-GUID: PcqKkf7V_Pt5NLaeVz9NFywkAri_ENU3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050

Since commit 9fce66583f06 ("netfilter: Exclude LEGACY TABLES on
PREEMPT_RT.") these options depend on IP_NF_IPTABLES_LEGACY or
IP6_NF_IPTABLES_LEGACY. The defconfig enables neither, so the entries
have no effect. arm64 dropped the same entries in commit a54929fb60ed
("arm64: defconfig: Drop unused legacy netfilter options").

Vincent Mailhol posted this removal for all architectures in March
2026 [1].

The resulting .config does not change.

Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-2-8eecb7fdd24d@kernel.org [1]
Co-developed-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
Signed-off-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Paul Walmsley acked the arch/riscv part of [1] in [2]. Krzysztof
Kozlowski asked for the series to be split per architecture [3]; it was
not posted again, and Vincent has since said that anyone may pick up or
rework its patches [4]. arm64 dropped its entries through Krzysztof's
arm64 defconfig series [5] (the commit named above).

This is the RISC-V part: the arch/riscv hunk of [1], with Vincent's
Signed-off-by and Paul's Acked-by carried over.

[2] https://lore.kernel.org/r/576cec38-a5e4-5391-2a57-b164e84a813f@kernel.org
[3] https://lore.kernel.org/r/febd0f7e-59f3-4ba4-8706-53c7353e3fe5@kernel.org
[4] https://lore.kernel.org/r/9d0bb966-91ab-49c2-ac45-204b1bf0e666@kernel.org
[5] https://lore.kernel.org/r/20260429-defconfig-v2-0-e4ed4186028b@oss.qualcomm.com
---
 arch/riscv/configs/defconfig | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 383fdd07a99f8..c233c1e865b87 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -81,18 +81,10 @@ CONFIG_IP_VS_NFCT=y
 CONFIG_NF_LOG_ARP=m
 CONFIG_NF_LOG_IPV4=m
 CONFIG_IP_NF_IPTABLES=m
-CONFIG_IP_NF_FILTER=m
-CONFIG_IP_NF_TARGET_REJECT=m
-CONFIG_IP_NF_NAT=m
-CONFIG_IP_NF_TARGET_MASQUERADE=m
 CONFIG_IP_NF_TARGET_REDIRECT=m
-CONFIG_IP_NF_MANGLE=m
 CONFIG_NF_LOG_IPV6=m
 CONFIG_IP6_NF_IPTABLES=m
 CONFIG_IP6_NF_MATCH_IPV6HEADER=m
-CONFIG_IP6_NF_FILTER=m
-CONFIG_IP6_NF_TARGET_REJECT=m
-CONFIG_IP6_NF_MANGLE=m
 CONFIG_BRIDGE=m
 CONFIG_BRIDGE_VLAN_FILTERING=y
 CONFIG_VLAN_8021Q=m

-- 
2.43.0

