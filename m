Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668102;
	b=zcFnZwqvIv//fxNrzONutOP+Z7z20YiM0nCwWvbSop4g7y2m40psnUJwyxPAULoAmXqb
	 lWO1ynjlUBexvWF58Ry1FZXL9Ht9tl0X6O+svn7DUsQ279v4QOkdTxXp6oTcAyNrwwj82
	 i9BWfD8wo3k1LSjBVTP9h1B1yO5MANOroRuc5wuA0wDVNgwqQYkm67ZV0/FO4LPgAdjoi
	 tdT9VYuZHfJVcvWvZsk76TBX+w67kJz16ULAoVC0iLqhsKcC1zAa05+8ZcUejnCPnU85P
	 q2Oh+/ZcTUs50VdxwM3CjR9qM/xJfrmVCVAX58RDlRG2hmNjxYMw5910y8q7lUXs4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aH339E4Akfs4OI7eJKKYHY3LvSNJwkgYKQ8+jm2coKk=;
	b=AxhLTq4rWDFKJ+fu6DARhL3dhU0Fru4yCziJ55yPnL0q+Z4qfphd4JFw1P2NFdUE0vQd
	 32bOcXl2YLsMtdtcAnTU5fBe/On7dZvRbbNDsap2kOLqNYiWtSmI+sEPsxcjs/mbRYoGz
	 WfL6/40uMR/DJZIgEFkC4aCqYFqdxShSLfFjgomqUcN427XUhdVG9c1Ek9mjn6+r/gC4Q
	 a24yD3K0R1YvI6RR4zXQStG29XamLeb1KQFDPN8J+EplzuT9OvRSsIPVv6CTWviBXOUHL
	 1Q+7+oLJ2cap5aEh0phmRaG0DqKCg1J8nElgCt04bT0tQW1BBgIshWDWj2cR0Ouv6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WooJ8A7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2416B606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 18:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WooJ8A7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735171F00936;
	Mon,  7 Dec 2026 18:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668101;
	bh=aH339E4Akfs4OI7eJKKYHY3LvSNJwkgYKQ8+jm2coKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WooJ8A7Q8vCxBhag1vlsSj0pGl2Ik1fEkLXngc7vJwdiYB0DK8gXcSmwtqi7NEbyd
	 A6ODdLjhLl7oMhpGTZG4RSI+iD2vGqsbZ4Xw62dsZtKCu0dy9kx5BmkJd9fbE+ofG6
	 JTWauGQe7tovglUHxHtCpf6ge1AtSCrtzxtTvnYqqWZ6JymoOcoo6iaWWyJ+BbF9bL
	 esEshRm7SSGze8wfbbEuqYQw78jCCMV6Q1DAvpU/vXOjr+JOKsKwMukNjL8+47p1BZ
	 JmvcyftLEcGRq7Ish5b1UFnx199boFYBOR+Ykj7HqoY/Map43EnA13jTKQvSe5Gzyl
	 ojMHD7dJAQ9Ag==
Message-ID: <sashiko-outbox-254729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: qcom: bam_dma: Fix runtime PM usage counter
 leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207171741.58862-1-s921975628@gmail.com>
References: <20261207171741.58862-1-s921975628@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:28:21 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: qcom: bam_dma: missing Fixes trailer for runtime PM
  leak fix
--

commit c8eee91ead5068c28e751f5bf507231609a6e894
Author: Yiwei Lin <s921975628@gmail.com>

> dmaengine: qcom: bam_dma: Fix runtime PM usage counter leak
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

[Severity: Low]
This fixes runtime PM usage counter leaks introduced when runtime PM
support was added.  Should this include:

  Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171741.5886=
2-1-s921975628@gmail.com?part=3D1
