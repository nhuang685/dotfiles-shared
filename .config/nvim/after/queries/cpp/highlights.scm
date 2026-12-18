; extends

; Keep template angles, qualified names and typed initializers independently styleable.
([
  (template_argument_list ["<" ">"] @punctuation.bracket.template)
  (template_parameter_list ["<" ">"] @punctuation.bracket.template)
  ("::" @punctuation.delimiter.scope)
  (compound_literal_expression value: (initializer_list ["{" "}"] @punctuation.bracket.construct))
] (#set! priority 101))
