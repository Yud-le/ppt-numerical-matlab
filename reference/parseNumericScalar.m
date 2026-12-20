function value = parseNumericScalar(text, label)
% Parse exactly one finite real number from text.
if nargin < 2 || isempty(label)
    label = 'Gia tri';
end
values = parseNumericVector(text);
if numel(values) ~= 1
    error('ParseNumericScalar:NotScalar', '%s phai la mot so.', label);
end
value = values(1);
end
