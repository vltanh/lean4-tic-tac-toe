module
public import TicTacToe.Common.LocalFamilies

namespace SixCube.Certificate

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem defense0 : Defense 0 [] :=
  no_targets

end SixCube.Certificate
