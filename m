Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338299;
	b=j6x4Ru8jjSEF5woI+jzRJQgh9qx4WV1OV0yNq72/Rqafz2jHctX6qPK9WxJ+IcF/jbLW
	 HjEPbRRWXuviuR59MF/QEb75XkqVna4LXwNQeGkbq1FCyPoLSqEBRr0qrFhEovFLfY5PZ
	 fnfQkq02hIP9wjtaaJaI2iBZyoQcJDVZNZ25L8iXHKmtEQb4m9RVEFQxfNk/7cn5mjl6S
	 ohI6xGYwslJRwhSv1MStW2uUdp8P7AJH2qep7KWYOj5L/2ZO7FdwKrL2JdZciOdEVhU1M
	 X2zo3ia6HK7etJ7Lkrkvvb6Dp9xIIEI/Sn+ElH2dHmlL2AQAFey15n0BDNf6R/RuK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338299;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=dWyah8klPZ9HAUW4O2OC7/qAahphVZtDxqLjSaMwHGI=;
	b=mELSQVJqvEEzV0EOQhH4JBJVbmI0kR1fbkie7jtO+s9ZRFauHQ8d9XQARfZIjBS6d1N9
	 hEfofXrQyRDKJl+n8u3mmaeYtaR7Dgdgk0RFU2EDfPqoinS68L+uy7z2iY3GbkErmgCho
	 vH2QGjWs8Qj+xPTwPbld7ivEWpeR9Si9jpuK0ijI4mlkXZ+jipRq3ScSfjnc7NOpuQgAU
	 p1Rvz9oP6b4PhPjOieb+SX/x0BYPtx3/HxkeXRToP4tbufIEnDh90OX/GSyYZfS50bIdt
	 jby26kyoEqHzZow8vZf7cmshtL7NmKWAdC8AUfS7kxg51a4mCctMLMM9cpgklQN9r2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNhTdiuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A143C606A31F;
	Tue, 15 Dec 2026 12:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNhTdiuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945F11F01567;
	Tue, 15 Dec 2026 12:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338299;
	bh=dWyah8klPZ9HAUW4O2OC7/qAahphVZtDxqLjSaMwHGI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XNhTdiuhm7ZKJAbC14Jwud1JFE9TbdFoeVuIJ5448zSBadT1YXGWZlW7gxaXlRuWb
	 eueoE7LZi0OijOrfJChFerGtRpD3qSzz6lUG/swiRRsnNOm7mvQMzt3K4pCXS1QtX+
	 uKd+dljP6Kgff4jw9YieVgYNQAkhMVtqweIvJ/j5nZjkSZkTZmqVIfWUjRwvpMEFBl
	 eVJffXrPSRAdUU+pPWlK532bdB6wEH8kuCxWqmf/YdOmvJbpoqblNKe5tzTWVG2efR
	 QGHX5ZthWYocOR4FEURwus8kj2Fz39fzp2Z/gwhRu4EEmW4MsBr+smONTKa48FtP1w
	 fFtOJ11RYZZAg==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261106-dma-gpi-subsys-v1-1-b37dcb4ba3c4@redhat.com>
References: <20261106-dma-gpi-subsys-v1-1-b37dcb4ba3c4@redhat.com>
Subject: Re: [PATCH] dmaengine: qcom: gpi: convert to
 subsys_platform_driver()
Message-Id: <179733829716.276377.4701207981991315757.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:17 +0530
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
X-Mailer: b4 0.14.3


On Fri, 06 Nov 2026 20:00:18 -0500, Brian Masney wrote:
> Reduce boilerplate code in this driver and convert it over to use
> the macro subsys_platform_driver().
> 
> Note that this driver is configured in the Kconfig to be a tristate,
> the driver doesn't have suppress_bind_attrs set, and there is no __exit
> function defined. This change will add an __exit function that
> unregisters the platform driver.
> 
> [...]

Applied, thanks!

[1/1] dmaengine: qcom: gpi: convert to subsys_platform_driver()
      commit: a7f64590ee3354031c785136186845edeaa65e49

Best regards,
-- 
~Vinod


