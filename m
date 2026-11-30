Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028106;
	b=uD6msBrpKl9JB0f2tRpF5cDC42w2btQGM9Sjx2OaQvzH6k6I3+qEuSheDX8SHvlcCrRw
	 N0EL+90azjgcmBYcJgib6duVMs08c1OEN4wiCc0URKJ242nBjMiJDF73cPw7uvhfAYgmx
	 It8H7W57KThkP/usrz/dn4/NlReAONqq9g5Nxza3nEvMZG9ZWdMmsFbKYb7ZP4VKl0zW6
	 WLKajZfASrKIif8mkuUTsqxuoShWwR7WVFUgOJvhbYwohjQmS0oA7c1mrTNECnXcG56es
	 jje97oiCYDdynL3PiMs5I00o5mbNDwUePnNaZOeUQGWdTRlWHONMSp1/ifEmdqkDG7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028106;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qzu3XvtTZPAb69lyt9XsRPeDHMnxmBTBGqn/lVK+uuI=;
	b=l1Ei6TojKUOJ3ozPxR4zwckvR/LSIQ8rHllHJbPibuTJnCVXeA4hVu/Qtyz+DlEi5s91
	 6Fc6fxycpORQmmhgtg/d4/oxsrciBc53VxmzCX95eqAQql9wfWM4dYaWb//coppjbUpcY
	 pRvYl13VoLRYlUnnM8NvPKPmfvaZwtVi1KEpbAtBTgbVfouvQywD5UuarKHQFTRFYETnv
	 xSwNJFDZHJ3J7IFFHvFuMYBYTC00jfCnhfpYlhr7LI2Tn8cZHr6yS6et5CA3FMO17hRzN
	 txzIH5fw8QKYE0NsVRP8f5Tzh1kdneMfQdWmHdZ2Rs8X+/RGxVYoHfUDU7q+XSW078g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7WGJdJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75164606A337
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 08:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7WGJdJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323471F00896;
	Mon, 30 Nov 2026 08:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028105;
	bh=qzu3XvtTZPAb69lyt9XsRPeDHMnxmBTBGqn/lVK+uuI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z7WGJdJGnO5PlX3+GM3vhEMUeM+8juSoL44SJcnGzoR56Q03AYE3bkE2rYapjWCJB
	 cbYRXHgSS2bvbJq+jOcwrIm7GDlNAd0hPBDpX0zocSmePWJVf2MY2ndc6mS4+ktEJ0
	 +kVarLQeP1/unmlP89oL5rZI9jvohQrUF5TPOOSxVV5G0sv/Qe++yDme6muI9dMw/e
	 rE5W3eC2WgpC2U3M56uhmB3UtaUXqsjJap8uv34nWK+WgDmOTvaafXFgFCjNxi4HPc
	 Qmb0qL8v1an05paviYxnF+8rGWz+7F8vJESn2gBcb1ZAsXxs2no9o0cEVyV7+a/WJt
	 N2E0EozJvLcQQ==
Message-ID: <aff70838-6d58-4f05-9019-a98662f8914f@kernel.org>
Date: Mon, 30 Nov 2026 09:41:40 +0100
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
Subject: Re: [PATCH 2/8] riscv: defconfig: drop the removed NFS_V4_1 option
To: Guodong Xu <guodong.xu@oss.qualcomm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
 linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
 Guodong Xu <guodong.xu@linux.dev>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
 <20261129-riscv-defconfig-cleanup-v1-2-a1499084d8bc@oss.qualcomm.com>
Content-Language: en-US
From: "Vincent Mailhol (Arm)" <mailhol@kernel.org>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-2-a1499084d8bc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 13:40, Guodong Xu wrote:
> Commit 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")
> removed NFS_V4_1 and made NFS v4.1 an always enabled part of NFS_V4,
> which the defconfig enables. The entry has no effect.
> 
> Vincent Mailhol posted this removal for all architectures in March
> 2026 [1].
> 
> The resulting .config does not change.
> 
> Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-3-8eecb7fdd24d@kernel.org [1]
> Co-developed-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
> Signed-off-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
> Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Acked-by: Vincent Mailhol (Arm) <mailhol@kernel.org>


Yours sincerely,
Vincent Mailhol

