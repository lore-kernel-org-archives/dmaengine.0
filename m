Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296507;
	b=TIQNetC1am3LgnISUbTqMrqCBL0POCBenkgauHiz5oSBhbNLoMuTh0MeqpRuoZAOX48e
	 aNu7SEjgKbw2S595gCr4CO8sLsuKuRwvN6+/JrUhtwc2RSLl8hwdrIvtuRMPuhGND27k2
	 /p+SUvw8dtt9pUOVwLr04qIJkR1N8QJQqzhNCycqfMf/qkcJ3YCiq72gJTZ/7td+vc5sd
	 pv46JN72hqUIeX7MqQdtn9l0iotNmqYIigifLur0iwpY0EYb+uRCLIj7yZqZABqbmYYHK
	 dLTaB95p/WiycRysYcj6HJss0LI3cVgJ5Hx9n+WKVYX1fsNNOJWQqH7tO2XiWhu/p7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O+oohmCydaLD4yJzYHAgmHhb8ZoRXATUxokfP35VsDk=;
	b=bJayosIfKDfPrcYRfC4KOFx0LdPQiSs46xd4iMWHHYQ9YKU3hk3BYNiXObW0bAesZsk0
	 gGG8E4m120Df+zBMvdTyMP7p/lNrT6q7qkXf2iTcSpgxLjhLErVrb+VRj4o8w3fNuA+sI
	 Y/8mDLxaB4AjjJM+gHztZvC+aCz6IUkZ3FExEwgFU9vex+yEgOzCfZPK8Nbnj0CmYqAzY
	 Gm94Er0KBivE2oryfj1kUaw02a2v+8/rXfFaQJVGVUUoo29elCDT2LtrxMUvcD80M+MzB
	 t1qBQM8QZtXM4kXN2javpbUGSRmAHZDDAyFfMAHI7hLo5EWfDugYlrr3BUaqlcy016g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVfzktZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgjFOTAY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5DE606A31F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVfzktZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgjFOTAY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6PIo2214961
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=O+oohmCydaLD4yJzYHAgmH
	hb8ZoRXATUxokfP35VsDk=; b=EVfzktZ2lA1XLubez6yTLGnOApbCc2cyeUVE2X
	ZVUXyfEOxieLs17B/Evq0k8+zSFIjaIihKX9dSwhkJE4cn0Y7tq+jKPhRl569oCf
	fDghggspsZe6+VGBjUUhD8gS1eJqE4AGHRzEY1n996TNQs9TP+e9y2SdA07utUjw
	/UqVbShfA24FsK4N2zDMfdabT3qiY8uv+Ob2+Q9m17HDY7A8c3Idmd0lNJgmrv9s
	81SMIeIqoDT4dCFMX5MPRJ4YyWlGfj883RLKDTkBkA1Mq/2wxsroJsDgMakOIHZg
	5DXxR+n4mqhBGzhfoRDSaxgli6WGr+H+DPf4yJMOFBvPw0Ow==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s8nkw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 01:01:45 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so169579a91.3
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 17:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296505; x=1797901305; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O+oohmCydaLD4yJzYHAgmHhb8ZoRXATUxokfP35VsDk=;
        b=JgjFOTAYtIY2+Llpefoc2cjojz9DbY4gNJPEv5V8dR3lHDeG1fqHeJFevpzBqYDfZy
         V5EyolcV/sWq+qjjGJH6LqTZcD5F8+aTUyYvYxfTDgoicNTf+YdudTv/WBe0y+YodLv3
         cZusJcxQ6Nk5dwFmMctBlxKlaNS6ufYR6WftuN4OBAtg6j3Z4W4wbDhErMWIOVu+YqwW
         B+FBaV5tiH6pU/oLocozpmBCTHx89PNNOVlAeIuYRupgrWAGBAbC0f0m8ZlTQmGYqEVY
         gpVybapo3NlFJXyLUKVKPqYOamXE3fonTxySK0A5Jrf+9WIEgjUYPYq0A9qJrRyFuz/K
         P3fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296505; x=1797901305;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+oohmCydaLD4yJzYHAgmHhb8ZoRXATUxokfP35VsDk=;
        b=zhuJfKfOCwn/DJdkm27iJ0STQ/nCBYrpRPwLd7D4ZiuKjSVnxamDKzrpGFkeVa60NL
         36pOw/Dy9rlvdGowH3i6/0vT9VAx13BqpwLAdqmUT6s2IVwH/hse4K0+AwFaRkTc/UNx
         ng+TkWrHiWtFH+2GSbA8SFIo8U45suEMrTns6NUYj6V9TgAhWNKDysdrjFaJLCCR5wnI
         MvTT/C6hksHMc0CYc1Ojmu2RHOJHm33g6N6f/Cgkanp+Bbxz1sigNL9jD/vFE9QgL++i
         Fk5rOQqwmNw/uaOp2cjvFliN9Gv36A2cbt2VbR8smZJ9JwKVVwTHZcNkQLus6RhcrRXd
         Zi2Q==
X-Forwarded-Encrypted: i=1; AL+hErEnMEXOvpKm4RMND2skSBHH4bv7mRFKIQlzupAYMR0PNL6EmjWbSWWS/F0CGlTidF2BiY+zaDFPaNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9vcPPFLqjYwDUhSlQCZf6Dpy7Tgg6GsaMzgb8+hOiKAJkriIc
	RrOeIyLXeFD9P7cnwuX95/pyV+5GPHHftCRhV0/nDKLykCBEwdqSSj/FBFVBtLqX3mNJB9cuQrs
	JYp81S8M6EXYrLzpGBcbwBkpgprxzuRrIpECGKQcHBKLWxmmsyp2goONL6U2JtUNlbKnjycQ=
X-Gm-Gg: AZFdTZeTQG3o2q2UjgiceOnX5N224Pl1LT3F7O1WSFinGg/8EKePyvHcCH8yB5hQqhW
	SCAPkamZFgh+5ZwehOECfBmLzWiLQaQzbhLe+BEPdS4C3WQWcAP0O/6HndBRDxmXhh1AI6NDUbG
	/YrjsIgYImu//TUlUgeCZPUHTeBv6W2I5bP+bc2ERV7+rYPFzP50O3nx+3WH1EhMmH6JVxT3IQI
	6qSCbV4EXbWb+qPRYAriX61Is8dRea5lIi3gszWxzN4OIHJxT1tyCOj/HIEpLzt6EOiNBXH8jAL
	2/bF3YxOXTYy6EGXjE++73Q0HesR9tqAHbA+cU6OlsXLkiW9Xs5bDqZnmZxZV3ydlibG+aUrhIy
	z+dOpHG6X/6Njk5ImuAKY4rI615/P2hicXorJbMX6Ak64HmDLPjtadHMI8nJqweKnYBt7YTDaqU
	C3N9lbHcAHSiY/j4qVIJmFyuXGxtWE8mwOt10KZD0jxQhnuqAKZw==
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b931357faemr627449a91.54.1797296504313;
        Mon, 14 Dec 2026 17:01:44 -0800 (PST)
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b931357faemr627412a91.54.1797296503708;
        Mon, 14 Dec 2026 17:01:43 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:43 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v3 0/9] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Tue, 15 Dec 2026 09:01:16 +0800
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF6RIGsC/5XQwW7DIAwG4Fepch6dMSSEnvYe0w5gzBKpSdqQR
 J2qvvtIWk2btMN2QTLCH/59LRKPLafisLsWIy9taoc+F+ppV1Dj+ncWbch1gYCVRJCChsAXcSY
 WoXPCD3MfkphPaRrZdeLrmddlZUswhioqMnYaObaX7aPXt1x7l1j40fXUrPymPq9q4mOcOE0id
 4x8TmJRD1XqB5Sv5zzodNfuFA1d106HnbdccYm6KslWRvoIUCmpQUtnYx1DicZE6+VGuYmanO+
 wM8qhQdQU0WvN4AJ6dA7qSIARrXIq1hz4Z5fSNljryRIZTbV3pQELADFiDApCjg86SF+sgZs2T
 cP4sS16kdvg/93pIgUIkmUAmdfriV+GlPbn2R3X9Pt8bD8t+E2X8Gcdsw6gJFfK2cz/ot9ut09
 XdVGOMgIAAA==
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296498; l=7217;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=wPaO82kzwYVSCe2fmDRZkwjh3zKWEFbwLQ02mC3XBIE=;
 b=hwwumqpQi795Zx4nVhb+CH44lE0giqr1U1H8rQQAHpP1v5s7syH8ZYsL306CRCW6Rk6kiyU6o
 MmMUxHjumJkAOySF9JrJMZxVCc7TkWT2p7xReV4udYdZ8ZXunwk/vh9
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX2F4015FMa8pN
 PwwArefWDtHeMJ+ftBKp70YDLC8c5OUyFLAgdVnNIxvIBCgSwDvXZb9Enxe7DWXGtM1Lte9bL2g
 PhsDqOfvnbTyHthQpb8Ca1KyjTigK5s=
X-Proofpoint-GUID: ylH-k6Puk_xnlgvXyrBLUMBFo2LnOl2f
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b209179 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=F3oKeBW142EYJxtZ3WcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: ylH-k6Puk_xnlgvXyrBLUMBFo2LnOl2f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX8Hem6F66rt5W
 3Q/a3ViHcnqKf7TrUb8xpnpVGZOMdohQfMQ2XljvF9WkzkFN9l+pftV0ukYr9VTCt1/UiJv/rLE
 ePO4DZeCHVo7HDPmkbTcprAneXCWlbP6xJ/0ca62XW6VeHkkJ7bfvSLANdOVYzNouhJ99BsI9BO
 f+jt9Bugap5sbLOr0RL+iser/5z/4CUVwHgdeUw+U2f3wCWvjU0L40XJ4Bpk4rS1d5eoOpNdwZ7
 7UnRn1/GHQnXrmPaIHUHpU5Ks0Hs47lRNC3E9L3ignlQxN0NWJothW/bredm8BVNqa138OUeQg3
 hmIkoqLBNU1QkWh9/iFgw/lxYF4cfjM6cmv40ZzuHDmKnhn1F8w+6NEdC1h0n+AsdaEZIkpkdJ7
 sQVRHn/nIa7uWBevbWP9o8dUtEJT3dEzVmluOgdzwBpzFoqSqod/Pc3aW/0aXZDxj6fKho18dp7
 OXul80evWqs1EqZ5iTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

QCE can submit more input bytes to BAM than the programmed crypto
segment consumes. CCM decryption can also request more output bytes
than the engine produces. QCE 6.0.0 additionally needs 4 KiB descriptor
FIFOs and initialized BAM pipes before crypto configuration and data DMA.

This revision retains the original eight fixes and adds CCM result
cache-line isolation before the AEAD changes that write request metadata
after mapping the DMA result. It addresses the v2 review feedback while
preserving Crypto5 ordering and byte-bounded input for legal SG layouts.

Base and prerequisites
----------------------

Base: next-20261211
  b9e6e52465c9671bf006314041a9f8fd5277f9b1

The series applies after these two patches from Bartosz Golaszewski's
QCE v15 series:
  crypto: qce - keep the device resumed until the request completes
  crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

The prerequisite commits were rebased locally for validation. Their
parent-removal lifetime review remains in the prerequisite thread;
this series does not claim to resolve that separate issue.

The FIFO and early-initialization patches also change BAM DMAengine
code and need coordination with the DMAengine maintainers.

Changes in v3
-------------

- Identify the FIFO quirk by QCE 6.0.0 rather than SM8850 revision 2.
  This also covers Molokai and removes the socinfo probe-order dependency.
  Leave the default for other versions, including fixed QCE 6.0.1.
- Flush the BAM pipe-enable write before returning to the client, make
  the public header self-contained, and recheck the fixed direction
  consistently with descriptor publication.
- Preserve ordinary BAM slave parameters during peripheral-only FIFO
  and initialization requests.
- Initialize Crypto6 pipes once during powered probe, after version and
  FIFO configuration and before algorithm registration.
- Share the Crypto5/Crypto6 start sequence across algorithm handlers.
- Restore ahash caller fields on runtime PM failure before dispatch and
  on a rejected enqueue; retain accepted asynchronous/backlog behavior.
- Borrow an input prefix that ends at a mapped segment boundary.
  Otherwise use a chained DMA-only table sized to the mapped prefix,
  without remapping or changing the parent mapping.
- Initialize complete AEAD and skcipher SG tables before cleanup can
  read their metadata.
- Give AEAD input views their own SG table, because CCM associated-data
  preparation can already use src_tbl to own the parent DMA mapping.
- Add cache-line isolation for the CCM DMA result. QCS9100 testing of
  the preceding candidate reproduced poisoned leading tag bytes.
  The isolation fix then passed clean full-selftest runs on QCS9100
  and Kaanapali.
- Remove the AI assistance sentences from commit messages and the
  internal document/section reference from the CCM code comment.

Changes in v2
-------------

- Add FIFO sizing, idle-pipe initialization, Crypto6 ordering and
  mapped-prefix support around the original four DMA corrections.
- Advertise ahash request-path allocations with the correct flag.
- Bound zero-AAD in-place CCM decrypt input and validate SG counts.
- Preserve upstream mapped-SG accounting and RX cancellation on
  descriptor-preparation failure.
- Add Fixes tags and correct the author/sign-off email address.

Previous versions
-----------------

v2:
https://lore.kernel.org/all/20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com/

v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

The pre-existing destination SG errno inversion remains a separate
patch, not a prerequisite for the current selftest series:
https://lore.kernel.org/all/20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com/

Testing and limits
------------------

The rebased candidate passed a W=1 ARM64 build of QCE, BAM and QCE core
without compiler warnings or errors. All 11 cumulative source prefixes
(two prerequisites and nine fixes) also passed W=1 builds. Host tests
of the actual helper code with mocked kernel interfaces passed
input-prefix boundaries,
allocation failures, Crypto5/Crypto6 ordering, and ahash request
restoration. Those tests do not replace hardware validation.

The complete v3 candidate passed all eight automatic full QCE selftests
on Kaanapali MTP (SM8850 revision 2.0, QCE 6.0.0). The tested kernel was
7.4.0-rc6-next-20261211-qce-v3-gb9e6e52465c9-dirty, built from the exact
reviewed source tree with the two prerequisites and these nine fixes.
CBC-AES, CTR-AES, XTS-AES, SHA256, HMAC-SHA256,
authenc(HMAC-SHA256,CBC-AES), CCM-AES and RFC4309-CCM-AES all passed.
The collected logs confirm notests=N, noslowtests=N,
fuzz_iterations=100 and aes_sw_max_len=512. Temporary diagnostic
instrumentation was absent. The complete image build also succeeded,
and its kernel, modules and UKI were checked for consistency.

Sparse is unavailable on the build host. No DT bindings are changed.

OpenAI Codex assisted with review-driven implementation, rebase and
message preparation. The requests were to address the published review
comments and preserve the validated QCE behavior. Hardware testing,
including the Kaanapali v3 regression, was performed by the submitter.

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

 drivers/crypto/qce/aead.c        | 183 ++++++++++++++++++++++++++++-----------
 drivers/crypto/qce/aead.h        |   6 +-
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/core.c        |  49 +++++++++++
 drivers/crypto/qce/core.h        |   7 ++
 drivers/crypto/qce/dma.c         | 107 ++++++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   5 ++
 drivers/crypto/qce/sha.c         | 121 ++++++++++++++++++++------
 drivers/crypto/qce/sha.h         |   5 +-
 drivers/crypto/qce/skcipher.c    |  69 ++++++++++++---
 drivers/dma/qcom/bam_dma.c       | 160 +++++++++++++++++++++++++++++-----
 include/linux/dma/qcom_bam_dma.h |  24 +++++
 12 files changed, 626 insertions(+), 115 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

