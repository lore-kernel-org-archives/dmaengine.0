Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854818;
	b=X0hFctZy2k5YGpFB1LwVjoYgObZ3kgjQA/a7++iZdDwr3v3MVsnwzPFKIZTNiaL6dUFb
	 878ukh7fdWvFLuykKO3F7M832ym2RNGtcgxdFMECwRzmEXiu7WgFLYPjf4MSr6G1cNEWc
	 +0iV9hJAq9OzPvjlruz1jE3c+T2PAdWnKdzOB0ABRQXYlD1McMc3+tlpgzNaTn6KhtO/9
	 VdsZGAyqaNfeH/7g4KOidtJxUVyYrPXqJRlkDJuzzfGx42KwhPyOH8Y7Bpj2e42cnpf1E
	 jH2B/sbSmkAs0I+I1ZmweobW+E2qjy5kj3mKBGlfavkUJ7iNJscLB5WtTlR8cAqVOBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
	b=4EfXP5WRRnpUOSpPKF1Rn1s+ajoj4RcazLJF581RzA2qPch2V1Up6CSboezGyCPBAUzv
	 FnABzm+RR3AW5KiJUQJDUEXdeOj2ZzBeEBR/1a66BRWimiw1gGf68kmVsUBak41aBIAwD
	 npAIxxQg4PH0JW7iJX6teMIclDBiuw3+wUeWHl2knwTnNmuAiIK2PLG/YwYT/8Mg6uG2L
	 hCuO+PKXyRiIN8JEFWef1yWNafEDH9CVPvok5M0ZAln40ozwrH5K0wtFkX511KJmil3Qs
	 EsQRuRsXY9wvgGCIvZudOrs9+mbru8/WVzpMZ6HEkjTN6c2j8+DkXf60uunGO3IUvlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGmD5oI6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOo+7GLX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84057606A33A
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84057606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGmD5oI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOo+7GLX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUxst2924314
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=obUdHj+ulepqDsLcUjiCrI
	EQZCF25ks7MXwnHSUJ+DU=; b=bGmD5oI6p+ugvZDEJvpbw1cdMrBhBWsqnWHNPY
	/1emf+G2qyVZk42ubPvq44fDTA2MafselYC8Aqvn615rm5VHpJVEq/fGjbuh1TGv
	c5p1d4+egzMXQERdKBOHgD+T/efw+rV3xcNbeM/04Kq3/dgZm5Y/0MKoF7FbmgOR
	PRjGsZ9Q0YQkMh9HRhAFCVTJP+90Jl3XtWDbGMOG104zu31nS/0Cfbf1jvtVOoVC
	Ln77hPOnqinnN5/+L5NvLT14GapYPvYbVqiotlnWxjP8On3A5tft3WpKsrYegtk8
	11UE4NL8wVkxPPAlu83PI1mVciZDzWaqJNgAWi0XAnYHjXTw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3js3gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:06:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so501235ad.0
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854812; x=1798459612; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
        b=OOo+7GLXICUeM2EKX1l8SUt/6YdfVKpashvrYYKoQIFEXaBay7VNqIeHqHTO9lN3kB
         LfROpix3aOO4Jht+lZb4pz/TzJo7loji6sIKHZDv+OnzUc288OfGjryDJU2UH3eAFf1D
         Vk1SYmWy1kK4AfKLBjVDIZU0apKQWNZpuEQe1aQqph9GMbf7cOCOm8DIOc6eyRbd01c0
         0w31lBi9HDW2eLzUnx9gUJVH8rhZlx59Cj12N/YE5GOBj+hh2Jk69wNFfnIt0WYtrGrB
         1s1AOj2IARiT6ylbjEcRnQez4cUHpIV9hCdBMN4TK5OyuwmtHmoIGted0Aw8lf9jTyLz
         LPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854812; x=1798459612;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
        b=eBnyoeQpf82IC5VC+VfppgnFPwtaHC7UnJ+myCP72K6eHAEIHUKHbpe8DZVEcnrQ3u
         LImn4zy/hWnv+STkOqV34feb+YdhSPtfCeyZHk80sH1WnwHjlHO5n9jPolNMXRHghiw3
         9w1ah/A4sl/PXD8GxQEHv6uwX/V6wB9VOqiAJX4WNRfBsNo1g69qBmn1V51jqx43km3k
         7Dlw6n4VVBbP3AXiXQ4u3PJUNmBHno1aPWQA3jptMqQuwB9zSKts7Q8mKpb8MvqDpfYE
         ZX3sN3NUXzLz9gEyrajYjtnGEYoZEz3w1kz6M83j7ZZYGi3yFfIdLm47XaZjwwtpZLRH
         RpZw==
X-Forwarded-Encrypted: i=1; AL+hErHiChjjnnEcJ9C1vEcsNVOypsej2M6Tb5uJw0Gfa2GLeJiYqxUaYFbV+bReeINsgNG3U3+W2InM8KI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjMlDJPD3M22CRrvtstMwF2LgT2ewnNpIlUlhxYb1xzG8th+b3
	dH61smYvXAmCpJ1had4FIosdJQ8kqLKTUSuuzaOjVVSpBqJELpY7H95AeAK1GUbRXOWAA9dto4/
	vKudqc/qJ67fNawh2sgmKUBCuaK+jKu6KOiDGyo9HIiUcKyJy6kjp/fUyGim6W94=
X-Gm-Gg: AZFdTZfr+nBig4uEYLQ66J+To535OU5r5luKYAJx3wr6jP4x0mEfG2gleFWhXYQi17p
	tjDBhxrTqUU+2ZiYeqfUYZXThp37LhxEfkDsSWwDsmpgb51+3s+qHKi4Dl1PDOkQ1lKm2fU0HZX
	D5MJ7eLx2NdBXyZFQyWd5pJXVaz/mKZhclGnTonGJU4ldo9D+gMuaitjvNT5Uc3TQ8ToBTdD3jq
	aDy7kDehkdgOiQ/NC5ZSVl79dfOWtMtcaF3wJVDmA/sUeYK9mOdDNcdBvq3bD3K1T6fOY8Stejt
	ZzqFJ9BChR+P9qWYLkY5ZAcY2Pp0Ekt29wT8c0w7gkvJRfwrwKsSZMGdIJPY+U1Q2sorzMnQBX3
	cAjirx07KwqmI6NSj7gcpN1w+5VoT6xsYz269gENqevzhozi5NH/BSYWHbfc88HTtKVYiVyYSgk
	lGUwG5wPm3N/nhAfVarRugQgSKLccjTdtt6ayhjB5vM7Yb0pC3nRusSw6F
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr50551945ad.15.1797854811727;
        Mon, 21 Dec 2026 04:06:51 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr50551725ad.15.1797854811057;
        Mon, 21 Dec 2026 04:06:51 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:06:50 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v4 0/9] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Mon, 21 Dec 2026 20:06:25 +0800
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEIWKWsC/5XQwW7DIAwG4Fepch6dMQRCT3uPaQcwZom0Nm1Io
 05V330kraZO2qTugmSEP/z7XGUeOs7VZnWuBp663PW7UuinVUWt372z6GKpKwQ0EkEK6iOfxIF
 YxK0XoT/uYhbHfR4H9lvx/Szo2rgarCVDVcH2A6futHz0+lbq4DOLMPgdtTO/qM+zmvkjjZxHU
 ToGPmQxqZsq9Q0q18cy6HjVrhT12203blbBseEatanJGStDAjBKatDSu9SkWKO1yQW5UH6ktuT
 brKzyaBE1JQxaM/iIAb2HJhFgQqe8Sg1H/tmltIvOBXJEVlMTfG3BAUBKmKKCWOKDjjJUc+C2y
 2M/fC6LnuQy+H93OkkBgmQdQZb1BuKXPuf14eg/5vTrciw/TXinS3hYx6IDKMlGeVf4P3R1r9c
 P66roKXipGxNDwt/0y+XyBaoV8UeQAgAA
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854805; l=6869;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=P/Sq88suqrJyxOz2PLHWpGqmirgEFedVe5c5Hk5FO3M=;
 b=iReEYMq6gPEuXGFIsfKe6EKVXA3YXeGuKw3tlycNRX39ZLwVZtX5yjc0rIwXzGIXNAiXQZtYX
 RaUTvo9GKEmDxyFMcy8XVrzI3YN9OKD8RbnjKEtrhi/G6T56Mg3sZXz
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: RCsg_TKF7TFlkGNSCMzxmU1e03js0Img
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXyZ5X3PRO9hqF
 Y+myyT5UiKTiG7wvCt4P+FsIXBsh3tp2kxcRcg3Afkg9VydtvxCMd8xi0JbP/lO8eoVXqgdVx65
 xhV8nV9V5eTC6pL7/kqCIropER2oiNQ=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b29165c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0cm6VicBle2W8RttxugA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: RCsg_TKF7TFlkGNSCMzxmU1e03js0Img
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX8z/Xx6NlOVX9
 tGJtsUKLXoz+uIDUPCFDIyPNbl97OSARBuojOIxFqloQCTPVWTJIZ/s/eQJV8NFNt5ioz8INJxb
 UfiW1t+zXswF5D7L+GAIXeE2bPyITilcTz4DgkaAx5cH7YPQv0u09JgDkVkKChO2HZ45thfKefj
 JiCK6WM96cCx7W17R7mCs8R1QHe4HItPWhBopyVbr6qSy10QhXLcv6MHgKiaG2VF+lwaLosEDgw
 aHeFOVJgm5Mfy87k1CzptkOYn/OzRyqLKZdVugJOdkzpDT0u2LCqho5NKhEv+0C+jwdKHX5v7Hl
 mS9/paGv/EODWfNfUQM7yKuz6fJGwlIpcAb6njsyl8tzMjDkaPOlzoeyoPQDY5wDQSqaDU4Pai6
 n8s/4a0iDwg14Xqv8hX+OxHHGhU5wMOQ5VW49ztAK+y/nIUhO42+v3fUZs44fi3lqKVxI5PUIql
 G9yDmRfy0LrnpM7svYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

QCE can send more bytes to BAM than the programmed input segment consumes,
or request more CCM decrypt output than the engine produces. QCE 6.0.0
also needs 4 KiB descriptor FIFOs and initialized pipes before the crypto
configuration and BAM data event.

This revision retains the nine fixes from v3 and addresses the new review
comments. The complete v4 candidate also passes all eight automatic full QCE
selftests on Kaanapali MTP.

Base and prerequisites
----------------------

Base: next-20261211, b9e6e52465c9671bf006314041a9f8fd5277f9b1.
Keep the tested base unchanged to isolate the review-driven changes.

Apply these two patches from Bartosz Golaszewski's QCE v15 series first:
  crypto: qce - keep the device resumed until the request completes
  crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

Their parent-removal lifetime review remains in the prerequisite thread.

Changes in v4
-------------

- Rewrite the FIFO description around the hardware limit and failure.
- Validate the BAM direction and publish the descriptor in one critical
  section using vchan_tx_prep_locked(). Remove post-publication access
  and the second lock acquisition. Reset paused with the hardware pipe.
- Explain the peripheral-only slave-configuration contract in the
  permanent BAM commit description, including FIFO-only requests.
- Flush QCE writes through the read-only version register before issuing
  Crypto6 data DMA. This series retains the existing Crypto5 ordering.
- Keep active ahash input in reqctx instead of modifying caller fields.
  Remove the restore_req callback and duplicated restoration code.
- Use nonblocking temporary SG allocation in the request paths instead
  of deriving sleepability from another queued request's flags.
- Borrow an exact-length AEAD source list; allocate a bounded table only
  when truncation is required. Preserve mapping and storage ownership.
- Correct the CCM isolation description at its position in the series:
  storage alignment does not change DMA lengths. The following CCM
  output-length patch supplies the direction-specific lengths.
- Add Fixes for the original unisolated CCM DMA buffer.

QCE already prepares and submits software descriptors; BAM initializes
the first pipe when issue_pending() runs. The optional initialization
configuration separates pipe enable from that data event. This still
needs coordination with the DMAengine maintainers.

Testing and limits
------------------

The candidate passed an ARM64 W=1 build of QCE, BAM and QCE core without
compiler warnings or errors. Tests of the actual helper code with mocked
kernel interfaces passed ahash update/final/digest caller preservation,
input bounds, allocation failure, AEAD borrowing and ownership, and the
Crypto5/Crypto6 start and readback sequence.

The complete v4 candidate passed all eight automatic full QCE selftests
on Kaanapali MTP (QCE 6.0.0), with notests=N, noslowtests=N,
fuzz_iterations=100 and aes_sw_max_len=512. The tested kernel was:

  7.4.0-rc6-next-20261211-qce-v4-gb9e6e52465c9-dirty

CBC, CTR and XTS AES, SHA256, HMAC-SHA256, authenc(HMAC-SHA256,CBC-AES),
CCM AES and RFC4309 CCM AES all reported selftest=passed for their QCE
drivers. Validation used automatic registration, without reloading the
driver, disabling tests or changing the software-fallback threshold.
The collector also checked the image and SoC markers and rejected QCE
selftest errors or Crypto BAM SMMU faults in the captured kernel log.

On QCS9100 Ride SX (SA8775P, QCE 5.6.3), v4 plus a local patch to
select the Crypto6 startup sequence on Crypto5 passed all eight
automatic full QCE selftests. The boot log confirmed
version=5.6.3 config_before_dma=1. The sequence enables the BAM pipes,
programs QCE, reads back the QCE version register, then issues data
DMA. This result covers the QCE 5.6.3 implementation on that board.

The v3 series also passed QCE selftests on Hawi.

Nonblocking SG allocation addresses the new allocation-context issue.
It does not establish that the existing mutex/runtime-PM queue path is
safe for arbitrary atomic callers. That broader dispatch contract and
the prerequisite's removal lifetime remain separate review topics.

Sparse is unavailable on the build host. No DT bindings are changed.

Previous versions
-----------------

v3:
https://lore.kernel.org/all/20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com/
v2:
https://lore.kernel.org/all/20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com/
v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

OpenAI Codex assisted with the review-driven implementation, test models
and message preparation. The requests were to address the published
comments while preserving the tested Kaanapali behavior.

---
Wenjia Zhang (9):
      crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
      crypto: qce: Bound hash input DMA to the current segment
      dmaengine: qcom: bam: Initialize idle pipes from slave config
      crypto: qce: Configure Crypto6 before issuing data DMA
      crypto: qce: Derive input prefixes from shared DMA mappings
      crypto: qce: Isolate the CCM DMA result buffer
      crypto: qce: Bound AEAD input DMA to the programmed segment
      crypto: qce: Size CCM decrypt output DMA for the tag length
      crypto: qce: Bound skcipher input DMA to cryptlen

 drivers/crypto/qce/aead.c        | 194 ++++++++++++++++++++++++++++-----------
 drivers/crypto/qce/aead.h        |   6 +-
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/common.c      |   6 +-
 drivers/crypto/qce/core.c        |  38 ++++++++
 drivers/crypto/qce/core.h        |   5 +
 drivers/crypto/qce/dma.c         | 107 ++++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   5 +
 drivers/crypto/qce/sha.c         | 114 +++++++++++++++--------
 drivers/crypto/qce/sha.h         |  13 ++-
 drivers/crypto/qce/skcipher.c    |  75 ++++++++++++---
 drivers/dma/qcom/bam_dma.c       | 158 ++++++++++++++++++++++++++-----
 drivers/dma/virt-dma.h           |  34 +++++--
 include/linux/dma/qcom_bam_dma.h |  24 +++++
 14 files changed, 632 insertions(+), 152 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

