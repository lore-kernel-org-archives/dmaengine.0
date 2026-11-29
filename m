Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956055;
	b=s5Vz8hruCLP5OFbVOm6hn+CzP0ajTUlwhKZc9jxGd/R9TWFd/+DFuhHWJHHyX509S+Ii
	 U53TSX0A+99T5ONAxnw2CpSGmdjNonHSavS2KjF3pRdL+1UPoUsclIUmYsfrxAzbtbdlS
	 /b4mGCf0mXa4PIljziQMHhqG1bE5G5u483xxTPYk2OWIYE7b6y6HoH+BJ1orx4pDVZXi+
	 lm294AYC0PoNvwWRQjzk5IV1mYL/jF6mYAkU4imKnbuS2iU/LUH20M9hDdBnos4A+EWKD
	 9wfJjQSv6GtYAI1sHN/Xc+F5y2pZY//A6xzDa8sqmQOe5EvKNX4UX3E4pN2Lz83Mbgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=;
	b=BymA3v4DuzkTuSIFfIoQ0gJ9RZiuoJ3hfwT9guJ2kVb6XyVJomE7dZzOCCryYzEElf7+
	 qP9ku02JXwa2bIUyUXi4sW9Qm6jYsddGZwot/k1H8EsT0M7VS4ES/Kj8zRLPiuaG1xZP2
	 9qceBeALOXgxQTGgarS4MSmvHa6U1aoBjYCsSqSUOUBpeILhK9e46XFZD8uxYzY/pj5Va
	 4HtntmfM2Zqig9gS6XFbpscIlpyGYVg2a02RAFoEZkFiqoshx1PhkrtQHIoNY0noMneWp
	 RirfWEGGHYEBGEVxJCFYqnAhT9+OCulb9ZCGkeAhHwNTFvqQsLv+IHrIZCh4m1/+3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCwIok23;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKrEmb5P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DCD606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93DCD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCwIok23;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKrEmb5P
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATANmBF3024196
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=; b=lCwIok23qx8XjUe3
	0k1VZXMxnsVE/zvrFn6Pl+tVpt/2vy5elZYlnmT6lja7bm1TH9b5kvouXJu9ec7S
	HS00d6pwhJtUhMdVVmWN2dXOLRpTCc9wlvC6XSeo4R3Txs30Sw50FMIwyVjppzoi
	DHwanQSZKqTL03UOyucuVI9lMYm9VZUB80BzjABQP1dNf1kPnLpF6E08YjrRwgBr
	mbtEbZisI0hBfq2+ZMLkbvU429EmmxSV5RqzNmOcDuq3lqpmWv5+CkvQ7oxgFJyq
	Z6+VReYWnorccuI9PzJpWDerFVDho9NWdPek5zVMbbolVBJh6mOCPrxnSK/cl/kV
	SKdn9Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqejuww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:40:53 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4bfc0b441so120471447b3.2
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956052; x=1796560852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=;
        b=JKrEmb5PG/FCtuQTBvfErNil9WCxjOf6yjW2lyb5JlbOecHQh3mauPHMQPLhp2h/xi
         5ArzF4+T5QXerLVzycTW241T68hc23kKU6jJmC1WAsxWMko2wMt7WKpUW35C+mGvQlML
         YRt/RRVDctCMwBTpdp7ws7W8k5MrbJOv0QfE5uFttwJuHD5FrxPcApZUWCVTLZb/Ub4G
         IgfJBnLYiTIB5mWFy/1LMMFpJkKVgMoyExBVLDF8TEya0sE/GN+7v/b3LlwqfvLMvs25
         v4m3rUiEi5cRgMlrrz5BPGDPVVFFb+qkVhrS37dxNwhJRNdCl9RMgzjGn/BNVOR159kn
         ic7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956052; x=1796560852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aoqclRx8Jcvt+I9vrt9xaAdC2UiSZzWDcMscqPxOCGo=;
        b=dEeadPv/3eTskd9FbPdmwoRmW4rUlnNOOnB2M5SsAuCjq/yImvceEIrQaLKj4ezjUz
         +hOl/xgJnMSEnF0lvFdjj4sjidEozrDON17vt6071T0oORa/9ixuVjW70/0k1H2nyA6h
         WvH0KYKU12Ca1eYO28aUrjvmCcOM1VIASxCfYlkK3m/GwdKRDvtcVEs3qjYf6gj8FxpA
         hNUxfcY6VGeD+I+mT2BOAhUH6wUkVaxwHhv31eC8uUrNu3LA/IRUTm+LSE9dK3IXXCcJ
         TxzfDYTlMLl0Xbn+xJkqxkjMQiR3u+H9WtLwNTfN7rfZqD6bBRMh2f7EHC8VNblNeEHG
         Pt+w==
X-Forwarded-Encrypted: i=1; AL+hErHHINwnjocExVNKq5dyZkbztQ7bJyVvOL/0TkJCP/GMV52X8eHG87/dJRGFFmanJngREAB4n4CxiZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jCbnLFqeF8zSyuNmgGALvSMYLzL72UPQL5dl3o6MgF+7vCbwG
	B8g37VBoJGqBpCerbfwaC4wfcXeFnVDdx5Yn/cTr3SClCe4DvcreAMHhUltEbEfHRBJ4PT54zGo
	l6oTy18xgERSlW2riVnPzCrdJxpZjTYCIR7/fxwXrezPESWUkvC5Y/tHiweGGpko=
X-Gm-Gg: AZFdTZeIMVLIqYASFlTfwPsz7napd8G6Zhk3qaf3faLWRnqjByNjC4BDyu2njLj1R+r
	mtobzvhWDCZxA+Vh9QdGGsn6VeTrfp/3wMWArIcSDukvpo8WD4hBJvF2j+oLJqnA8RWE7y0z2MF
	8QJfWXV5G4nZW42UqEOMaVGi/w9htOw82QnyDBlALCdZ+AEJR0+BwFb+miWqdT9c7lmn2yUrT6E
	H8YO6UCiiiR2zhWyw92J7aGYFNs46ZXAhCE03L/LOdseuivt9eYbQh9JHHiaAyNG7UzEqKzMu+I
	sCTG6Jr6LtT9dSsBAoCQ8HpmfVHb5w/p76RY5tsi2N32f5D9wlbPTlLsNR3bBEJ8zyjFUrLEuAu
	W6Hbv3WwTapo0fAB7vipKSUlXIMb9W6/d+r700jBlUY8L8mp00deIdgsCmivaiXU/G6IZj0hM0N
	mA15dKvxeTGg==
X-Received: by 2002:a05:690c:799:b0:8b4:d584:6165 with SMTP id 00721157ae682-8b52043ff55mr123481047b3.21.1795956052334;
        Sun, 29 Nov 2026 04:40:52 -0800 (PST)
X-Received: by 2002:a05:690c:799:b0:8b4:d584:6165 with SMTP id 00721157ae682-8b52043ff55mr123480907b3.21.1795956051703;
        Sun, 29 Nov 2026 04:40:51 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202c089dsm115696557b3.22.2026.11.29.04.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:51 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:19 -0500
Subject: [PATCH 2/8] riscv: defconfig: drop the removed NFS_V4_1 option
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-2-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1884;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=xSNcCM+f+BB/I2b/1RdI3TPBVIn5Au2obM3IIQ7RZ5I=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWdvb5c3zP/8WnqO2ty5sn1e29sY3W3Nu7pXcVVr+q
 O1oOW9tRykLgxgXg6yYIsvhoy3ZW1/5RPs+5/wBM4eVCWQIAxenAEzE6A8jw7eYP0FXW38fX5fV
 rzklMGOx0CQj6cOGktvnJ9WHH177bTXDf6c+483Fy7Iyr3Pddc17aM94/NKBn6klfVW36+483iL
 gzwMA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-GUID: 6lDPtcpddy9zd2eLEvmhFBF17PjLSCp7
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0c1d55 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=z8hfbx0pDd6LITkES_AA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: 6lDPtcpddy9zd2eLEvmhFBF17PjLSCp7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX0JLfMoz0hTPX
 5q8wODVq038Ob1tjivg660C479cSq/BJUKx16t59dZknmyAVwzfgUGF7s/E606R+SW0GYHbLXUV
 azt61x+CEqYBAKQFx7TqnUqp26inXDuS79S2ugDlDDh4LSAjWsoGdEcfiHd9nlLiqxnsnGHKkxP
 UvXVn1Yhdr7OeXOuOyRkLeor/ltbAXNrL6Mu8V4A3IPNzOncVLX8y4yfcKr79078/5qEZ1TFhwU
 i8HRsguedyFJ/yXoNpEl2yetIg4ryAz5nikU6YeNu+Um7/HFaW8TWjnf7TGN0VXZ8bPh+sAE79p
 u/8utaucZH5j/rqvF0zFtXzFklh/C66JFWWTdOWXsYnkF/SZzlMXnLDH+R3euJhXDMA93be3kMx
 LJIZZgzxLXQ9V8o/eXE1VWg1g1VgC7FMsY5llVxFejnkpdr0eM+8s2Tqogiw+N/MVTXMurJyhka
 7KwVlx4812XR6W3Qh8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXzPOdYjSpQ/NA
 5j3BqptD9FudUH852Ycg+My864YmEhUstO5hHk8+ACbLWAnI2ql2gub9mY0UCtFHKjg3Q9a7M3B
 +P1sjvjMnUi8Ll1jD+cpjRhpHRzvHhI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050

Commit 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")
removed NFS_V4_1 and made NFS v4.1 an always enabled part of NFS_V4,
which the defconfig enables. The entry has no effect.

Vincent Mailhol posted this removal for all architectures in March
2026 [1].

The resulting .config does not change.

Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-3-8eecb7fdd24d@kernel.org [1]
Co-developed-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
Signed-off-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Paul Walmsley acked the arch/riscv part of [1] in [2]. Krzysztof
Kozlowski asked for the series to be split per architecture [3]; it was
not posted again, and Vincent has since said that anyone may pick up or
rework its patches [4]. arm64 dropped its entry through a patch that
is applied in the soc tree, branch soc/defconfig [5].

This is the RISC-V part: the arch/riscv hunk of [1], with Vincent's
Signed-off-by and Paul's Acked-by carried over.

[2] https://lore.kernel.org/r/2a5bb9cf-3f0c-6069-6412-cd4c5c4e8b78@kernel.org
[3] https://lore.kernel.org/r/febd0f7e-59f3-4ba4-8706-53c7353e3fe5@kernel.org
[4] https://lore.kernel.org/r/9d0bb966-91ab-49c2-ac45-204b1bf0e666@kernel.org
[5] https://lore.kernel.org/r/20261111220718.2586239-1-takano32@gmail.com
---
 arch/riscv/configs/defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index c233c1e865b87..f2cf025653978 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -288,7 +288,6 @@ CONFIG_TMPFS_POSIX_ACL=y
 CONFIG_HUGETLBFS=y
 CONFIG_NFS_FS=y
 CONFIG_NFS_V4=y
-CONFIG_NFS_V4_1=y
 CONFIG_NFS_V4_2=y
 CONFIG_ROOT_NFS=y
 CONFIG_9P_FS=y

-- 
2.43.0

