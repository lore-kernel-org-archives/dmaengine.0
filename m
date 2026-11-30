Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028091;
	b=ft1xVuPDtIiqfdfEF1cVm0qIKUPLEsyRFju3pvIOHVj/vkz9cpKfayR0XY2SRcxBSUYi
	 dUy7DDr/4PtPQUIIxPBChpjleNgb3yTgqfSSaq3tEkajbLWzER5OGBMVJ++jTVtC/EYvf
	 bPpltNOIRkG/KD5YZzByn3Ixy+xjlrv+W1/B34rX1tqkKBqYVPILq08MU7uj+klKkrtoa
	 rGMDctx1y5Hex5ZrQAxbEvUgnS5gZ7vQYi2Oel275lCAvTILPMaFxzK60Ye9oz/A3UVJH
	 i6P+x64k17+wOBG3wJzvaZqsaSSZuQsLxXJEtn5IUu43iRfQk22vuseuXDtbh4j9E3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028091;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qYuSCkJ/r9k/UbotS5QpPdN2FJgzu8y90OCuZ16cWZo=;
	b=wQkqld1+3Sr6qQ8/Q0qIWhnxQyZN4+xhi0e02cCREqeIzwh7KbeBOvYgsdQick7anDEC
	 9qZcrjjaw4I1kaFrLqx38PZqXnnSJlM4IPrBnM8HgyCsgbo/8RGLOyUOO0sRnn6ak0Y0n
	 9YRcuEdEs2NMqlKBxQQ34Y/uykDpMk5eocs8pMNFS+MeqzRfzPsjQ3AIlm2PmoyBWPciW
	 kug6PKth12qRsK2tKeAcUHNGYEaihX5TEM49ViJwEnPL8r6bw0lV7dtva0bQO7DXqVBzG
	 j6Q+SKD1fFdAZ9iSC9jOcXdaaNfMcV5glCRIe0Dym+ElXMEF891OkDpXeKyeyC5CA1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVMktVBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C9C606A6A0
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 08:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVMktVBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256821F00897;
	Mon, 30 Nov 2026 08:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028090;
	bh=qYuSCkJ/r9k/UbotS5QpPdN2FJgzu8y90OCuZ16cWZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RVMktVBtE8E8Qoxb6w+pIhzZJ2WIxnGyjGshuv3F4TytqMtwRBCCRcAXu3bXKzzUa
	 goNZT60vK/zsilGL4wuG4gUQD15Mf7GvN3PdLuin9IsRtgM4CDyESu49eDDOfA0BIQ
	 3Lryt2vNgynfOKtthBMCbDrmmBsJQnj7kPh2f/EPwyHGhf4oPIo3tltiLmepQIhnpK
	 ig+xJjRMrZQRPO9Leh2oKnDsksidQsSwK92wgqLRcOEXS04tWJOGcgGqYj7vAZGUXW
	 /n6NGybDAnLwUaBuUi7ucISdS9LfFYLwhG/nPCS5XKwKq5jPovUh3xNs9pCH4VEx4J
	 JaZWvamw7ZgzQ==
Message-ID: <5f7eebb4-4959-4a2a-8499-e2dea452c4dc@kernel.org>
Date: Mon, 30 Nov 2026 09:41:18 +0100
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
Subject: Re: [PATCH 1/8] riscv: defconfig: drop unused legacy netfilter
 options
To: Guodong Xu <guodong.xu@oss.qualcomm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
 linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
 Guodong Xu <guodong.xu@linux.dev>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
 <20261129-riscv-defconfig-cleanup-v1-1-a1499084d8bc@oss.qualcomm.com>
Content-Language: en-US
From: "Vincent Mailhol (Arm)" <mailhol@kernel.org>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-1-a1499084d8bc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 13:40, Guodong Xu wrote:
> Since commit 9fce66583f06 ("netfilter: Exclude LEGACY TABLES on
> PREEMPT_RT.") these options depend on IP_NF_IPTABLES_LEGACY or
> IP6_NF_IPTABLES_LEGACY. The defconfig enables neither, so the entries
> have no effect. arm64 dropped the same entries in commit a54929fb60ed
> ("arm64: defconfig: Drop unused legacy netfilter options").
> 
> Vincent Mailhol posted this removal for all architectures in March
> 2026 [1].
> 
> The resulting .config does not change.
> 
> Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-2-8eecb7fdd24d@kernel.org [1]
> Co-developed-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
> Signed-off-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
> Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Acked-by: Vincent Mailhol (Arm) <mailhol@kernel.org>


Yours sincerely,
Vincent Mailhol

